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
;;;; package org.allbinary.logic.communication.log.config.type

(defclass LogConfigType (JObject)
  ((f_logUtil :initform nil)
   (f_name :initform nil)
   (f_description :initform nil)))

(defvar LogConfigType.jcell_availableLogConfigTypes :jnone)
(defun LogConfigType.jstatic_availableLogConfigTypes ()
  (when (eq LogConfigType.jcell_availableLogConfigTypes :jnone) (setq LogConfigType.jcell_availableLogConfigTypes nil) (setq LogConfigType.jcell_availableLogConfigTypes (BasicArrayListD.jnew_0)))
  LogConfigType.jcell_availableLogConfigTypes)
(defun LogConfigType.jset_availableLogConfigTypes (value) (setq LogConfigType.jcell_availableLogConfigTypes value))
(gv-define-simple-setter LogConfigType.jstatic_availableLogConfigTypes LogConfigType.jset_availableLogConfigTypes)

    
(defun LogConfigType.jnew_2 (l_name l_description)
  (let ((this (make-instance 'LogConfigType)))
    (LogConfigType.jinit_2 this l_name l_description)
    this))

(defun LogConfigType.jinit_2 (this l_name l_description)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_description) l_description)
        (jm_add_1 (LogConfigType.jstatic_availableLogConfigTypes) this)))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this LogConfigType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getDescription_0) (cl-defgeneric jm_getDescription_0 (this)))
(cl-defmethod jm_getDescription_0 ((this LogConfigType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_description)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this LogConfigType) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_value))))

    
(unless (fboundp 'jm_setDescription_1) (cl-defgeneric jm_setDescription_1 (this p1)))
(cl-defmethod jm_setDescription_1 ((this LogConfigType) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_description) l_value))))


(JR.classPackage "LogConfigType" "org.allbinary.logic.communication.log.config.type")

