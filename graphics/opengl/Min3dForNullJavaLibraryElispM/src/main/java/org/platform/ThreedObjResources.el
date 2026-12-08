;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.platform

(defclass ThreedObjResources (JObject)
  ((f_hashtable :initform nil)))

(defvar ThreedObjResources.jcell_instance :jnone)
(defun ThreedObjResources.jstatic_instance ()
  (when (eq ThreedObjResources.jcell_instance :jnone) (setq ThreedObjResources.jcell_instance nil) (setq ThreedObjResources.jcell_instance (ThreedObjResources.jnew_0)))
  ThreedObjResources.jcell_instance)
(defun ThreedObjResources.jset_instance (value) (setq ThreedObjResources.jcell_instance value))
(gv-define-simple-setter ThreedObjResources.jstatic_instance ThreedObjResources.jset_instance)

(defun ThreedObjResources.jnew_0 ()
  (let ((this (make-instance 'ThreedObjResources)))
    (ThreedObjResources.jinit_0 this)
    this))

(defun ThreedObjResources.jinit_0 (this)
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
  this)

    
(defun ThreedObjResources.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ThreedObjResources.jstatic_instance)))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this ThreedObjResources) l_resourceName)
  (let (l_resourceName2)
    (cl-block jreturn
        (setf l_resourceName2 (jm_get_1 (JR.lexicalField this 'f_hashtable) l_resourceName))
        (if (not (null l_resourceName2))
            (progn
            (cl-return-from jreturn l_resourceName2)))
        (cl-return-from jreturn l_resourceName))))


(JR.classPackage "ThreedObjResources" "org.platform")

