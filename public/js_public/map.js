
document.querySelectorAll('area[data-type="shop"]').forEach(area => {
    area.addEventListener('click', () => {
        console.log(area.dataset.id);
    });
});
const image = document.getElementById('plattegrond-image');
const svg = document.getElementById('svg-overlay');

// 用原始坐标 + viewBox，完全不依赖缩放计算
function buildOverlay() {
    const nw = image.naturalWidth;
    const nh = image.naturalHeight;
    console.log(nw+"   "+nh)

    svg.setAttribute('viewBox', `0 0 ${nw} ${nh}`);
    svg.setAttribute('preserveAspectRatio', 'none');
    svg.innerHTML = '';

    document.querySelectorAll('area').forEach(area => {
        const coords = area.coords.split(',').map(Number);
        const shape = area.shape;
        const label = area.getAttribute('oldtitle') || area.id;
        let el;

        if (shape === 'rect') {
            el = document.createElementNS('http://www.w3.org/2000/svg', 'rect');
            el.setAttribute('x', coords[0]);
            el.setAttribute('y', coords[1]);
            el.setAttribute('width', coords[2] - coords[0]);
            el.setAttribute('height', coords[3] - coords[1]);
        } else if (shape === 'circle') {
            el = document.createElementNS('http://www.w3.org/2000/svg', 'circle');
            el.setAttribute('cx', coords[0]);
            el.setAttribute('cy', coords[1]);
            el.setAttribute('r', coords[2]);
        } else if (shape === 'poly') {
            el = document.createElementNS('http://www.w3.org/2000/svg', 'polygon');
            const points = [];
            for (let i = 0; i < coords.length; i += 2) {
                points.push(`${coords[i]},${coords[i+1]}`);
            }
            el.setAttribute('points', points.join(' '));
        }

        if (el) {
            el.classList.add('area-shape');
            el.dataset.areaId = area.id;

            // tooltip
            const title = document.createElementNS('http://www.w3.org/2000/svg', 'title');
            title.textContent = label;
            el.appendChild(title);

            svg.appendChild(el);

            // 同步 hover 效果
            area.addEventListener('mouseenter', () => el.classList.add('hovered'));
            area.addEventListener('mouseleave', () => el.classList.remove('hovered'));
            el.addEventListener('mouseenter', () => el.classList.add('hovered'));
            el.addEventListener('mouseleave', () => el.classList.remove('hovered'));
        }
    });
}

// 图片加载完再生成 overlay
if (image.complete && image.naturalWidth) {
    buildOverlay();
} else {
    image.addEventListener('load', buildOverlay);
}
