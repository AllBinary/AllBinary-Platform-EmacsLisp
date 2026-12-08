;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.util.cache

(defclass PoolTypeFactory (JObject)
  ((f_VECTOR_POOL :initform nil)))

(defvar PoolTypeFactory.jcell_instance :jnone)
(defun PoolTypeFactory.jstatic_instance ()
  (when (eq PoolTypeFactory.jcell_instance :jnone) (setq PoolTypeFactory.jcell_instance nil) (setq PoolTypeFactory.jcell_instance (PoolTypeFactory.jnew_0)))
  PoolTypeFactory.jcell_instance)
(defun PoolTypeFactory.jset_instance (value) (setq PoolTypeFactory.jcell_instance value))
(gv-define-simple-setter PoolTypeFactory.jstatic_instance PoolTypeFactory.jset_instance)

(defun PoolTypeFactory.jnew_0 ()
  (let ((this (make-instance 'PoolTypeFactory)))
    (PoolTypeFactory.jinit_0 this)
    this))

(defun PoolTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_VECTOR_POOL) (PoolType.jnew_1 (slot-value (CacheTypeFactory.jm_getInstance_0) 'f_NO_CACHE)))
  this)

    
(defun PoolTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PoolTypeFactory.jstatic_instance)))))


(JR.classPackage "PoolTypeFactory" "org.allbinary.logic.util.cache")

