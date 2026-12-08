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
;;;; package org.allbinary.logic.visual.transform.info.objectConfig

(defclass OverrideStoreTransformInfoObjectConfig (GenericStoreTransformInfoObjectConfig)
  ())

    
(defun OverrideStoreTransformInfoObjectConfig.jnew_2 (l_abeClientInformation l_transformInfoInterface)
  (let ((this (make-instance 'OverrideStoreTransformInfoObjectConfig)))
    (OverrideStoreTransformInfoObjectConfig.jinit_2 this l_abeClientInformation l_transformInfoInterface)
    this))

(defun OverrideStoreTransformInfoObjectConfig.jinit_2 (this l_abeClientInformation l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GenericStoreTransformInfoObjectConfig" 2 this l_abeClientInformation l_transformInfoInterface) nil)))
  this)

    
(defun OverrideStoreTransformInfoObjectConfig.jnew_3 (l_abeClientInformation l_transformInfoInterface l_document)
  (let ((this (make-instance 'OverrideStoreTransformInfoObjectConfig)))
    (OverrideStoreTransformInfoObjectConfig.jinit_3 this l_abeClientInformation l_transformInfoInterface l_document)
    this))

(defun OverrideStoreTransformInfoObjectConfig.jinit_3 (this l_abeClientInformation l_transformInfoInterface l_document)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GenericStoreTransformInfoObjectConfig" 3 this l_abeClientInformation l_transformInfoInterface l_document) nil)
        (jm_setDocument_1 this (jm_generate_1 this (jm_toXmlDoc_0 this)))))
  this)

    
(defun OverrideStoreTransformInfoObjectConfig.jnew_4 (l_abeClientInformation l_transformInfoInterface l_name l_type)
  (let ((this (make-instance 'OverrideStoreTransformInfoObjectConfig)))
    (OverrideStoreTransformInfoObjectConfig.jinit_4 this l_abeClientInformation l_transformInfoInterface l_name l_type)
    this))

(defun OverrideStoreTransformInfoObjectConfig.jinit_4 (this l_abeClientInformation l_transformInfoInterface l_name l_type)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GenericStoreTransformInfoObjectConfig" 4 this l_abeClientInformation l_transformInfoInterface l_name l_type) nil)
        (jm_setDocument_1 this (jm_generate_1 this (jm_toXmlDoc_0 this)))))
  this)

    
(unless (fboundp 'jm_generate_1) (cl-defgeneric jm_generate_1 (this p1)))
(cl-defmethod jm_generate_1 ((this OverrideStoreTransformInfoObjectConfig) l_objectConfigDocument)
  (if (or (and l_objectConfigDocument (with-no-warnings (cl-next-method-p)) (cl-find-class 'Document) (not (JR.instanceOf l_objectConfigDocument 'Document)))) (cl-call-next-method)
  (let (l_newObjectConfigDocument)
    (cl-block jreturn
        (setf l_newObjectConfigDocument (JR.superCall (quote GenericStoreTransformInfoObjectConfig) (function jm_generate_1) this l_objectConfigDocument))
        (cl-return-from jreturn l_newObjectConfigDocument)))))
(JR.inheritStatics "OverrideStoreTransformInfoObjectConfig" "GenericStoreTransformInfoObjectConfig")


(JR.classPackage "OverrideStoreTransformInfoObjectConfig" "org.allbinary.logic.visual.transform.info.objectConfig")

