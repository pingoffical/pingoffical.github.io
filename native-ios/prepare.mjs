import {mkdir,copyFile} from 'node:fs/promises';
await mkdir('www',{recursive:true});
for(const f of ['index.html','manifest.webmanifest','icon-192.png','icon-512.png','icon.svg','legacy.html','ping-push-sw.js']) await copyFile('../'+f,'www/'+f);
