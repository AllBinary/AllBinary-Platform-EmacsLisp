;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package admin.taghelpers

(defclass AuthenticationHelperUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar AuthenticationHelperUtil.jcell_instance :jnone)
(defun AuthenticationHelperUtil.jstatic_instance ()
  (when (eq AuthenticationHelperUtil.jcell_instance :jnone) (setq AuthenticationHelperUtil.jcell_instance nil) (setq AuthenticationHelperUtil.jcell_instance (AuthenticationHelperUtil.jnew_0)))
  AuthenticationHelperUtil.jcell_instance)
(defun AuthenticationHelperUtil.jset_instance (value) (setq AuthenticationHelperUtil.jcell_instance value))
(gv-define-simple-setter AuthenticationHelperUtil.jstatic_instance AuthenticationHelperUtil.jset_instance)

(defun AuthenticationHelperUtil.jnew_0 ()
  (let ((this (make-instance 'AuthenticationHelperUtil)))
    (AuthenticationHelperUtil.jinit_0 this)
    this))

(defun AuthenticationHelperUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun AuthenticationHelperUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AuthenticationHelperUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_isAuthorized_2) (cl-defgeneric jm_isAuthorized_2 (this p1 p2)))
(cl-defmethod jm_isAuthorized_2 ((this AuthenticationHelperUtil) l_authenticationHelper l_filePath)
  (let (l_endIndex l_fullPath l_downloadFilePermissions l_userRoles l_userRole l_basicUserRole)
    (cl-block jreturn
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START) l_filePath) this "isAuthorized()")))
        (setf l_endIndex (jm_getLastSeparatorIndex_1 (HttpRequestUtil.jm_getInstance_0) l_filePath))
        (setf l_fullPath (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.substring l_filePath 0 l_endIndex)) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf l_downloadFilePermissions (HttpFilePermissions.jnew_1 l_fullPath))
        (setf l_userRoles (jm_getUserRoles_0 l_downloadFilePermissions))
        (setf l_userRole (jm_getRole_0 l_authenticationHelper))
        (setf l_basicUserRole (jm_getBasicUserRole_0 l_userRole))
        (if (jm_contains_1 l_userRoles l_basicUserRole)
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Authorized" this "isAuthorized()")))
            (cl-return-from jreturn t))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Not Authorized: " (jm_toString_0 l_basicUserRole)) this "isAuthorized()")))
            (cl-return-from jreturn nil))))))


(JR.classPackage "AuthenticationHelperUtil" "admin.taghelpers")

