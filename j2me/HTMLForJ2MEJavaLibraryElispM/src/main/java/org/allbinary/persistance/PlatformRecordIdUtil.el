;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.persistance

(defclass PlatformRecordIdUtil (JObject)
  ((f_PLATFORM_SHORT_NAME :initform nil)))

(defvar PlatformRecordIdUtil.jcell_instance :jnone)
(defun PlatformRecordIdUtil.jstatic_instance ()
  (when (eq PlatformRecordIdUtil.jcell_instance :jnone) (setq PlatformRecordIdUtil.jcell_instance nil) (setq PlatformRecordIdUtil.jcell_instance (PlatformRecordIdUtil.jnew_0)))
  PlatformRecordIdUtil.jcell_instance)
(defun PlatformRecordIdUtil.jset_instance (value) (setq PlatformRecordIdUtil.jcell_instance value))
(gv-define-simple-setter PlatformRecordIdUtil.jstatic_instance PlatformRecordIdUtil.jset_instance)

(defun PlatformRecordIdUtil.jnew_0 ()
  (let ((this (make-instance 'PlatformRecordIdUtil)))
    (PlatformRecordIdUtil.jinit_0 this)
    this))

(defun PlatformRecordIdUtil.jinit_0 (this)
    (setf (slot-value this 'f_PLATFORM_SHORT_NAME) "HTML")
  this)

    
(defun PlatformRecordIdUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PlatformRecordIdUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getRecordId_2) (cl-defgeneric jm_getRecordId_2 (this p1 p2)))
(cl-defmethod jm_getRecordId_2 ((this PlatformRecordIdUtil) l_abeClientInformation l_baseRecordId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_toShortString_0 l_abeClientInformation)) (slot-value (CommonSeps.jm_getInstance_0) 'f_UNDERSCORE)) (JR.lexicalField this 'f_PLATFORM_SHORT_NAME)) l_baseRecordId))))))


(JR.classPackage "PlatformRecordIdUtil" "org.allbinary.persistance")

