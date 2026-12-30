//
//  InjectedScript.swift
//  MyApp
//
//  Created by Max Choi on 12/30/26.
//

enum InjectedScript {
    static let source = #"""
    (function() {
        'use strict';

        const post = (type, data) => {
            try {
                window.webkit?.messageHandlers?.native?.postMessage({ type, data: data || {} });
            } catch (e) {}
        };

        // Leave room at the top-left of the rail for macOS traffic-light buttons.
        const macStyle = document.createElement('style');
        macStyle.textContent = `
            #rail {
                padding-top: 46px !important;
            }
        `;
        document.head.appendChild(macStyle);

        const clickIf = (id) => {
            const el = document.getElementById(id);
            if (el && !el.disabled) { el.click(); return true; }
            return false;
        };

        window.__zahru = {
            send: () => clickIf('send'),

            focusComposer: () => {
                const box = document.getElementById('box');
                if (box) { box.focus(); return true; }
                return false;
            },

            openSettings: () => clickIf('gear'),
            openProfile:  () => clickIf('me'),
            showAnnouncements: () => clickIf('annBtn'),

            toggleChannels: () => {
                const btn = document.getElementById('chbtn');
                if (btn && getComputedStyle(btn).display !== 'none') { btn.click(); return true; }
                const panel = document.getElementById('chans');
                if (panel) { panel.classList.toggle('open'); return true; }
                return false;
            },

            toggleMembers: () => {
                const btn = document.getElementById('sbtn');
                if (btn && getComputedStyle(btn).display !== 'none') { btn.click(); return true; }
                const panel = document.getElementById('side');
                if (panel) { panel.classList.toggle('open'); return true; }
                return false;
            },

            closeOverlays: () => {
                const lightbox = document.getElementById('lightbox');
                if (lightbox && lightbox.classList.contains('on')) {
                    lightbox.classList.remove('on');
                    return true;
                }
                let closed = false;
                document.querySelectorAll('.open').forEach(el => {
                    el.classList.remove('open');
                    closed = true;
                });
                return closed;
            },

            reload: () => location.reload()
        };

        document.addEventListener('keydown', (e) => {
            if (e.key === 'Escape' && !e.defaultPrevented) {
                window.__zahru.closeOverlays();
            }
        });

        post('ready', { title: document.title });

        const gate = document.getElementById('gate');
        if (gate) {
            new MutationObserver(() => {
                post('gate', { hidden: gate.classList.contains('off') });
            }).observe(gate, { attributes: true, attributeFilter: ['class'] });
        }

        const feed = document.getElementById('feed');
        if (feed) {
            new MutationObserver((mutations) => {
                for (const m of mutations) {
                    for (const node of m.addedNodes) {
                        if (node.nodeType !== 1 || !node.classList.contains('msg')) continue;

                        const whoEl = node.querySelector('.who');
                        let who = '';
                        if (whoEl) {
                            const clone = whoEl.cloneNode(true);
                            clone.querySelectorAll('.rk').forEach(el => el.remove());
                            who = clone.textContent.trim();
                        }

                        const bub = node.querySelector('.bub');
                        let text = '';
                        if (bub) {
                            text = bub.querySelector('.pic') ? '📷 Image' : bub.textContent.trim();
                        }

                        const isMe = node.classList.contains('me');
                        post('message', { who, text: text.slice(0, 280), isMe });
                    }
                }
            }).observe(feed, { childList: true });
        }

        const titleEl = document.querySelector('title');
        if (titleEl) {
            new MutationObserver(() => {
                post('title', { title: document.title });
            }).observe(titleEl, { childList: true, characterData: true, subtree: true });
        }
    })();
    """#
}
