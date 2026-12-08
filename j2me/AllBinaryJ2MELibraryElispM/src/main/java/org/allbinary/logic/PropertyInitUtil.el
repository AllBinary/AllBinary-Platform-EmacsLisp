;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2026 AllBinary 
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
;;;; package org.allbinary.logic

(defclass PropertyInitUtil (JObject)
  ())

(defvar PropertyInitUtil.jcell_instance :jnone)
(defun PropertyInitUtil.jstatic_instance ()
  (when (eq PropertyInitUtil.jcell_instance :jnone) (setq PropertyInitUtil.jcell_instance nil) (setq PropertyInitUtil.jcell_instance (PropertyInitUtil.jnew_0)))
  PropertyInitUtil.jcell_instance)
(defun PropertyInitUtil.jset_instance (value) (setq PropertyInitUtil.jcell_instance value))
(gv-define-simple-setter PropertyInitUtil.jstatic_instance PropertyInitUtil.jset_instance)

(defun PropertyInitUtil.jnew_0 ()
  (let ((this (make-instance 'PropertyInitUtil)))
    (PropertyInitUtil.jinit_0 this)
    this))

(defun PropertyInitUtil.jinit_0 (this)
  this)

    
(defun PropertyInitUtil.jm_getInstance_1 (l_value)
  (let (l_commonStrings l_logUtil)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (jm_putF_3 l_logUtil (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "PropertyInitUtil: ") l_value)) l_logUtil (slot-value l_commonStrings 'f_CONSTRUCTOR))
        (cl-return-from jreturn (PropertyInitUtil.jstatic_instance)))))


(JR.classPackage "PropertyInitUtil" "org.allbinary.logic")

