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
;;;; package org.allbinary.servlet

(defclass BlisketServletUtil (JObject)
  ())

(defvar BlisketServletUtil.jcell_instance :jnone)
(defun BlisketServletUtil.jstatic_instance ()
  (when (eq BlisketServletUtil.jcell_instance :jnone) (setq BlisketServletUtil.jcell_instance nil) (setq BlisketServletUtil.jcell_instance (BlisketServletUtil.jnew_0)))
  BlisketServletUtil.jcell_instance)
(defun BlisketServletUtil.jset_instance (value) (setq BlisketServletUtil.jcell_instance value))
(gv-define-simple-setter BlisketServletUtil.jstatic_instance BlisketServletUtil.jset_instance)

(defun BlisketServletUtil.jnew_0 ()
  (let ((this (make-instance 'BlisketServletUtil)))
    (BlisketServletUtil.jinit_0 this)
    this))

(defun BlisketServletUtil.jinit_0 (this)
  this)

    
(defun BlisketServletUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BlisketServletUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this BlisketServletUtil) l_request)
  (let (l_urlGlobals)
    (cl-block jreturn
        (setf l_urlGlobals (AppUrlGlobals.jnew_0))
        (jm_setWebappPath_1 l_urlGlobals (jm_getRealPath_1 (jm_getServletContext_0 l_request) (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR)))
        (URLGLOBALS.jm_init_1 l_urlGlobals)
        (WebappClassLoaderInfo.jm_setLoader_1 (jm_getClassLoader_0 (jm_getClass_0 this))))))


(JR.classPackage "BlisketServletUtil" "org.allbinary.servlet")

