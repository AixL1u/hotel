/**
 * 房产中介管理系统 JavaScript
 */

// 页面加载完成后执行
document.addEventListener('DOMContentLoaded', function() {
    // 初始化表单验证
    initFormValidation();
    
    // 初始化确认对话框
    initConfirmDialogs();
    
    // 初始化消息自动隐藏
    initAlertAutoHide();
    
    // 初始化搜索功能
    initSearch();
});

/**
 * 表单验证
 */
function initFormValidation() {
    // 登录表单验证
    const loginForm = document.getElementById('loginForm');
    if (loginForm) {
        loginForm.addEventListener('submit', function(e) {
            const username = document.getElementById('username').value.trim();
            const password = document.getElementById('password').value.trim();
            
            if (!username) {
                e.preventDefault();
                showAlert('请输入用户名', 'error');
                return;
            }
            if (!password) {
                e.preventDefault();
                showAlert('请输入密码', 'error');
                return;
            }
        });
    }
    
    // 注册表单验证
    const registerForm = document.getElementById('registerForm');
    if (registerForm) {
        registerForm.addEventListener('submit', function(e) {
            const username = document.getElementById('username').value.trim();
            const password = document.getElementById('password').value.trim();
            const confirmPassword = document.getElementById('confirmPassword').value.trim();
            const phone = document.getElementById('phone').value.trim();
            const email = document.getElementById('email').value.trim();
            
            if (!username) {
                e.preventDefault();
                showAlert('请输入用户名', 'error');
                return;
            }
            if (username.length < 3 || username.length > 20) {
                e.preventDefault();
                showAlert('用户名长度应为3-20个字符', 'error');
                return;
            }
            if (!password) {
                e.preventDefault();
                showAlert('请输入密码', 'error');
                return;
            }
            if (password.length < 6) {
                e.preventDefault();
                showAlert('密码长度至少6个字符', 'error');
                return;
            }
            if (password !== confirmPassword) {
                e.preventDefault();
                showAlert('两次输入的密码不一致', 'error');
                return;
            }
            if (phone && !/^1[3-9]\d{9}$/.test(phone)) {
                e.preventDefault();
                showAlert('请输入正确的手机号', 'error');
                return;
            }
            if (email && !/^[\w-]+(\.[\w-]+)*@[\w-]+(\.[\w-]+)+$/.test(email)) {
                e.preventDefault();
                showAlert('请输入正确的邮箱地址', 'error');
                return;
            }
        });
    }
    
    // 房源表单验证
    const houseForm = document.getElementById('houseForm');
    if (houseForm) {
        houseForm.addEventListener('submit', function(e) {
            const title = document.getElementById('title').value.trim();
            const address = document.getElementById('address').value.trim();
            const price = document.getElementById('price').value.trim();
            const area = document.getElementById('area').value.trim();
            const type = document.getElementById('type').value;
            
            if (!title) {
                e.preventDefault();
                showAlert('请输入房源标题', 'error');
                return;
            }
            if (!address) {
                e.preventDefault();
                showAlert('请输入房源地址', 'error');
                return;
            }
            if (!price || isNaN(price) || parseFloat(price) <= 0) {
                e.preventDefault();
                showAlert('请输入正确的价格', 'error');
                return;
            }
            if (!area || isNaN(area) || parseFloat(area) <= 0) {
                e.preventDefault();
                showAlert('请输入正确的面积', 'error');
                return;
            }
            if (!type) {
                e.preventDefault();
                showAlert('请选择房源类型', 'error');
                return;
            }
        });
    }
}

/**
 * 确认对话框
 */
function initConfirmDialogs() {
    // 删除确认
    document.querySelectorAll('.btn-delete').forEach(function(btn) {
        btn.addEventListener('click', function(e) {
            if (!confirm('确定要删除吗？此操作不可恢复！')) {
                e.preventDefault();
            }
        });
    });
    
    // 状态切换确认
    document.querySelectorAll('.btn-toggle-status').forEach(function(btn) {
        btn.addEventListener('click', function(e) {
            const currentStatus = btn.dataset.status;
            const message = currentStatus === '1' ? '确定要下架该房源吗？' : '确定要上架该房源吗？';
            if (!confirm(message)) {
                e.preventDefault();
            }
        });
    });
}

/**
 * 消息自动隐藏
 */
function initAlertAutoHide() {
    const alerts = document.querySelectorAll('.alert');
    alerts.forEach(function(alert) {
        setTimeout(function() {
            alert.style.transition = 'opacity 0.5s ease';
            alert.style.opacity = '0';
            setTimeout(function() {
                alert.remove();
            }, 500);
        }, 5000);
    });
}

/**
 * 搜索功能
 */
function initSearch() {
    const searchInput = document.getElementById('searchKeyword');
    if (searchInput) {
        // 回车搜索
        searchInput.addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                document.getElementById('searchForm').submit();
            }
        });
    }
}

/**
 * 显示提示消息
 */
function showAlert(message, type) {
    // 移除已有的提示
    const existingAlert = document.querySelector('.alert-js');
    if (existingAlert) {
        existingAlert.remove();
    }
    
    // 创建新提示
    const alert = document.createElement('div');
    alert.className = 'alert alert-' + type + ' alert-js';
    alert.style.position = 'fixed';
    alert.style.top = '100px';
    alert.style.left = '50%';
    alert.style.transform = 'translateX(-50%)';
    alert.style.zIndex = '9999';
    alert.style.minWidth = '300px';
    alert.style.textAlign = 'center';
    alert.textContent = message;
    
    document.body.appendChild(alert);
    
    // 自动隐藏
    setTimeout(function() {
        alert.style.transition = 'opacity 0.5s ease';
        alert.style.opacity = '0';
        setTimeout(function() {
            alert.remove();
        }, 500);
    }, 3000);
}

/**
 * 格式化价格
 */
function formatPrice(price, type) {
    if (type === '出租') {
        return price.toLocaleString() + ' 元/月';
    } else {
        if (price >= 10000) {
            return (price / 10000).toFixed(2) + ' 万元';
        }
        return price.toLocaleString() + ' 元';
    }
}

/**
 * 图片预览
 */
function previewImage(input) {
    if (input.files && input.files[0]) {
        const reader = new FileReader();
        reader.onload = function(e) {
            const preview = document.getElementById('imagePreview');
            if (preview) {
                preview.src = e.target.result;
                preview.style.display = 'block';
            }
        };
        reader.readAsDataURL(input.files[0]);
    }
}

/**
 * 返回上一页
 */
function goBack() {
    window.history.back();
}

/**
 * 打印页面
 */
function printPage() {
    window.print();
}
