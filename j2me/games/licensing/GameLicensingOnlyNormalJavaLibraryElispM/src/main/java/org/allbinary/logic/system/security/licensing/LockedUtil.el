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

(defclass LockedUtil (JObject)
  ())

(JR.registerInterfaces (quote LockedUtil) (quote (LockedUtilInterface )))

(defvar LockedUtil.jcell_instance :jnone)
(defun LockedUtil.jstatic_instance ()
  (when (eq LockedUtil.jcell_instance :jnone) (setq LockedUtil.jcell_instance nil) (setq LockedUtil.jcell_instance (LockedUtil.jnew_0)))
  LockedUtil.jcell_instance)
(defun LockedUtil.jset_instance (value) (setq LockedUtil.jcell_instance value))
(gv-define-simple-setter LockedUtil.jstatic_instance LockedUtil.jset_instance)

(defun LockedUtil.jnew_0 ()
  (let ((this (make-instance 'LockedUtil)))
    (LockedUtil.jinit_0 this)
    this))

(defun LockedUtil.jinit_0 (this)
  this)

    
(defun LockedUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LockedUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_isLocked_0) (cl-defgeneric jm_isLocked_0 (this)))
(cl-defmethod jm_isLocked_0 ((this LockedUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isLockedFeature_1) (cl-defgeneric jm_isLockedFeature_1 (this p1)))
(cl-defmethod jm_isLockedFeature_1 ((this LockedUtil) l_lockableFeatrue)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "LockedUtil" "LockedUtilInterface")


(JR.classPackage "LockedUtil" "org.allbinary.logic.system.security.licensing")

