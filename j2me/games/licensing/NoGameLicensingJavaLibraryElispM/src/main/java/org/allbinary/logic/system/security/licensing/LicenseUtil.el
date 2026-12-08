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
;;;; package org.allbinary.logic.system.security.licensing

(defclass LicenseUtil (JObject)
  ())

(defvar LicenseUtil.jcell_instance :jnone)
(defun LicenseUtil.jstatic_instance ()
  (when (eq LicenseUtil.jcell_instance :jnone) (setq LicenseUtil.jcell_instance nil) (setq LicenseUtil.jcell_instance (LicenseUtil.jnew_0)))
  LicenseUtil.jcell_instance)
(defun LicenseUtil.jset_instance (value) (setq LicenseUtil.jcell_instance value))
(gv-define-simple-setter LicenseUtil.jstatic_instance LicenseUtil.jset_instance)

(defun LicenseUtil.jnew_0 ()
  (let ((this (make-instance 'LicenseUtil)))
    (LicenseUtil.jinit_0 this)
    this))

(defun LicenseUtil.jinit_0 (this)
  this)

    
(defun LicenseUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LicenseUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this LicenseUtil))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this LicenseUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this LicenseUtil) l_running)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_shouldWait_1) (cl-defgeneric jm_shouldWait_1 (this p1)))
(cl-defmethod jm_shouldWait_1 ((this LicenseUtil) l_commandListener)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isRunning_0 this)))))


(JR.classPackage "LicenseUtil" "org.allbinary.logic.system.security.licensing")

