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
;;;; package org.allbinary.input.automation.module.generic.configuration.profile

(defclass GenericProfileDataWorkerType (JObject)
  ((f_name :initform nil)))

(JR.registerInterfaces (quote GenericProfileDataWorkerType) (quote (GenericProfileDataWorkerTypeInterface )))

(defvar GenericProfileDataWorkerType.jcell_hashMap :jnone)
(defun GenericProfileDataWorkerType.jstatic_hashMap ()
  (when (eq GenericProfileDataWorkerType.jcell_hashMap :jnone) (setq GenericProfileDataWorkerType.jcell_hashMap nil) (setq GenericProfileDataWorkerType.jcell_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0))))
  GenericProfileDataWorkerType.jcell_hashMap)
(defun GenericProfileDataWorkerType.jset_hashMap (value) (setq GenericProfileDataWorkerType.jcell_hashMap value))
(gv-define-simple-setter GenericProfileDataWorkerType.jstatic_hashMap GenericProfileDataWorkerType.jset_hashMap)

(defvar GenericProfileDataWorkerType.jcell_SAVED_CAPTURE :jnone)
(defun GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE ()
  (when (eq GenericProfileDataWorkerType.jcell_SAVED_CAPTURE :jnone) (setq GenericProfileDataWorkerType.jcell_SAVED_CAPTURE nil) (setq GenericProfileDataWorkerType.jcell_SAVED_CAPTURE (SavedCaptureGenericProfileDataWorkerType.jstatic_SAVED_CAPTURE)))
  GenericProfileDataWorkerType.jcell_SAVED_CAPTURE)
(defun GenericProfileDataWorkerType.jset_SAVED_CAPTURE (value) (setq GenericProfileDataWorkerType.jcell_SAVED_CAPTURE value))
(gv-define-simple-setter GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE GenericProfileDataWorkerType.jset_SAVED_CAPTURE)

(defvar GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE :jnone)
(defun GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE ()
  (when (eq GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE :jnone) (setq GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE nil) (setq GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE (GenericProfileDataWorkerType.jnew_1 (JR.concat "Screen " (jm_getName_0 (InputImageType.jstatic_CAPTURE))))))
  GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE)
(defun GenericProfileDataWorkerType.jset_SCREEN_CAPTURE (value) (setq GenericProfileDataWorkerType.jcell_SCREEN_CAPTURE value))
(gv-define-simple-setter GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE GenericProfileDataWorkerType.jset_SCREEN_CAPTURE)

(defvar GenericProfileDataWorkerType.jcell_COMPARISON :jnone)
(defun GenericProfileDataWorkerType.jstatic_COMPARISON ()
  (when (eq GenericProfileDataWorkerType.jcell_COMPARISON :jnone) (setq GenericProfileDataWorkerType.jcell_COMPARISON nil) (setq GenericProfileDataWorkerType.jcell_COMPARISON (GenericProfileDataWorkerType.jnew_1 (jm_getName_0 (InputImageType.jstatic_COMPARISON)))))
  GenericProfileDataWorkerType.jcell_COMPARISON)
(defun GenericProfileDataWorkerType.jset_COMPARISON (value) (setq GenericProfileDataWorkerType.jcell_COMPARISON value))
(gv-define-simple-setter GenericProfileDataWorkerType.jstatic_COMPARISON GenericProfileDataWorkerType.jset_COMPARISON)

(defvar GenericProfileDataWorkerType.jcell_MOTION :jnone)
(defun GenericProfileDataWorkerType.jstatic_MOTION ()
  (when (eq GenericProfileDataWorkerType.jcell_MOTION :jnone) (setq GenericProfileDataWorkerType.jcell_MOTION nil) (setq GenericProfileDataWorkerType.jcell_MOTION (GenericProfileDataWorkerType.jnew_1 (jm_getName_0 (InputImageType.jstatic_MOTION)))))
  GenericProfileDataWorkerType.jcell_MOTION)
(defun GenericProfileDataWorkerType.jset_MOTION (value) (setq GenericProfileDataWorkerType.jcell_MOTION value))
(gv-define-simple-setter GenericProfileDataWorkerType.jstatic_MOTION GenericProfileDataWorkerType.jset_MOTION)

    
(defun GenericProfileDataWorkerType.jnew_1 (l_name)
  (let ((this (make-instance 'GenericProfileDataWorkerType)))
    (GenericProfileDataWorkerType.jinit_1 this l_name)
    this))

(defun GenericProfileDataWorkerType.jinit_1 (this l_name)
    
  (let ()
    (cl-block jreturn
        (jm_setName_1 this l_name)
        (jm_put_2 (GenericProfileDataWorkerType.jstatic_hashMap) (jm_getName_0 this) this)))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GenericProfileDataWorkerType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this GenericProfileDataWorkerType) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this GenericProfileDataWorkerType) l_document)
  (let (l_node)
    (cl-block jreturn
        (setf l_node (ModDomHelper.jm_createTextNode_3 l_document (GenericProfileDataWorkerData.jstatic_NAME) (JR.lexicalField this 'f_name)))
        (cl-return-from jreturn l_node))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GenericProfileDataWorkerType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat "GenericProfileDataWorkerType: " (jm_getName_0 this))))))

    
(defun GenericProfileDataWorkerType.jm_getInstance_1 (l_node)
  (let (l_name)
    (cl-block jreturn
        (setf l_name (DomNodeHelper.jm_getTextNodeValue_1 l_node))
        (cl-return-from jreturn (jm_get_1 (GenericProfileDataWorkerType.jstatic_hashMap) l_name)))))
(JR.inheritStatics "GenericProfileDataWorkerType" "GenericProfileDataWorkerTypeInterface")


(JR.classPackage "GenericProfileDataWorkerType" "org.allbinary.input.automation.module.generic.configuration.profile")

