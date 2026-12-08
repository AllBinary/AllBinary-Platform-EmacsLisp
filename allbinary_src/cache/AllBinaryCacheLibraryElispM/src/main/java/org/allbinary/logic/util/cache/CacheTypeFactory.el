;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.util.cache

(defclass CacheTypeFactory (JObject)
  ((f_NO_CACHE :initform nil)
   (f_CACHE :initform nil)
   (f_SET :initform nil)
   (f_CACHE_VECTOR :initform nil)))

(defvar CacheTypeFactory.jcell_instance :jnone)
(defun CacheTypeFactory.jstatic_instance ()
  (when (eq CacheTypeFactory.jcell_instance :jnone) (setq CacheTypeFactory.jcell_instance nil) (setq CacheTypeFactory.jcell_instance (CacheTypeFactory.jnew_0)))
  CacheTypeFactory.jcell_instance)
(defun CacheTypeFactory.jset_instance (value) (setq CacheTypeFactory.jcell_instance value))
(gv-define-simple-setter CacheTypeFactory.jstatic_instance CacheTypeFactory.jset_instance)

(defun CacheTypeFactory.jnew_0 ()
  (let ((this (make-instance 'CacheTypeFactory)))
    (CacheTypeFactory.jinit_0 this)
    this))

(defun CacheTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_NO_CACHE) (CacheType.jnew_2 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
    (setf (slot-value this 'f_CACHE) (CacheType.jnew_2 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
    (setf (slot-value this 'f_SET) (CacheType.jnew_2 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) "Set"))
    (setf (slot-value this 'f_CACHE_VECTOR) (CacheType.jnew_2 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
  this)

    
(defun CacheTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CacheTypeFactory.jstatic_instance)))))


(JR.classPackage "CacheTypeFactory" "org.allbinary.logic.util.cache")

