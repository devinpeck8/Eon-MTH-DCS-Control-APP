# EON DCS iPhone beta

This is the first iPhone interface for the MTH WTIU, using the known home-network address 192.168.86.147. It includes a basic network-request test and a TMCC address field.

**Important:** MTH confirms WTIU support for Lionel TMCC via its own DCS app, but does not publish a third-party operating-command protocol. This beta does not send locomotive commands. A verified protocol/API is needed before adding throttle, horn, bell, direction, or lash-up control. Do not send guessed bytes to a powered layout.

Build web files with `npm run build`. This is not yet a signed/installable iPhone IPA.