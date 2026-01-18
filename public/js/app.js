(function(){
  const sidebar = document.getElementById('sidebar');
  const toggle = document.getElementById('sidebarToggle');

  if(toggle){
    toggle.addEventListener('click', () => {
      if(window.innerWidth <= 1100){
        sidebar.classList.toggle('is-open');
        return;
      }
      sidebar.classList.toggle('is-collapsed');
    });
  }

  // Collapse / expand
  document.querySelectorAll('[data-collapse]').forEach(btn => {
    btn.addEventListener('click', () => {
      const key = btn.getAttribute('data-collapse');
      const panel = document.querySelector(`[data-collapse-panel="${key}"]`);
      if(!panel) return;
      const isOpen = panel.classList.contains('is-open');
      panel.classList.toggle('is-open', !isOpen);
      btn.classList.toggle('is-expanded', !isOpen);
    });
  });
})();
