;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.platform

(defclass OpenGLResources (JObject)
  ())

(defvar OpenGLResources.jcell_instance :jnone)
(defun OpenGLResources.jstatic_instance ()
  (when (eq OpenGLResources.jcell_instance :jnone) (setq OpenGLResources.jcell_instance nil) (setq OpenGLResources.jcell_instance (OpenGLResources.jnew_0)))
  OpenGLResources.jcell_instance)
(defun OpenGLResources.jset_instance (value) (setq OpenGLResources.jcell_instance value))
(gv-define-simple-setter OpenGLResources.jstatic_instance OpenGLResources.jset_instance)

(defun OpenGLResources.jnew_0 ()
  (let ((this (make-instance 'OpenGLResources)))
    (OpenGLResources.jinit_0 this)
    this))

(defun OpenGLResources.jinit_0 (this)
  this)

    
(defun OpenGLResources.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLResources.jstatic_instance)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this OpenGLResources))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isExcluded_1) (cl-defgeneric jm_isExcluded_1 (this p1)))
(cl-defmethod jm_isExcluded_1 ((this OpenGLResources) l_name)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getIdentifier_3) (cl-defgeneric jm_getIdentifier_3 (this p1 p2 p3)))
(cl-defmethod jm_getIdentifier_3 ((this OpenGLResources) l_name l_defType l_defPackage)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_openRawResource_1) (cl-defgeneric jm_openRawResource_1 (this p1)))
(cl-defmethod jm_openRawResource_1 ((this OpenGLResources) l_id)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_openRawResourceFromName_1) (cl-defgeneric jm_openRawResourceFromName_1 (this p1)))
(cl-defmethod jm_openRawResourceFromName_1 ((this OpenGLResources) l_resourceName)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getResourceAsStream_1) (cl-defgeneric jm_getResourceAsStream_1 (this p1)))
(cl-defmethod jm_getResourceAsStream_1 ((this OpenGLResources) l_resourceName)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getPackageName_0) (cl-defgeneric jm_getPackageName_0 (this)))
(cl-defmethod jm_getPackageName_0 ((this OpenGLResources))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "OpenGLResources" "org.platform")

