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

(defclass TransformInfoObjectConfigInterface (JObject)
  ())

(JR.registerInterfaces (quote TransformInfoObjectConfigInterface) (quote (DomDocumentMappingInterface )))

(defun TransformInfoObjectConfigInterface.jnew_0 ()
  (let ((this (make-instance 'TransformInfoObjectConfigInterface)))
    (TransformInfoObjectConfigInterface.jinit_0 this)
    this))

(defun TransformInfoObjectConfigInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_containsView_1) (cl-defgeneric jm_containsView_1 (this p1)))
(cl-defmethod jm_containsView_1 ((this TransformInfoObjectConfigInterface) l_transformInfoInterface)
  (JR.throw (JR.newException "AbstractMethodError" "containsView")))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this TransformInfoObjectConfigInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))

    
(unless (fboundp 'jm_getTransformsGroup_1) (cl-defgeneric jm_getTransformsGroup_1 (this p1)))
(cl-defmethod jm_getTransformsGroup_1 ((this TransformInfoObjectConfigInterface) l_group)
  (JR.throw (JR.newException "AbstractMethodError" "getTransformsGroup")))

    
(unless (fboundp 'jm_getTransforms_0) (cl-defgeneric jm_getTransforms_0 (this)))
(cl-defmethod jm_getTransforms_0 ((this TransformInfoObjectConfigInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTransforms")))

    
(unless (fboundp 'jm_getParentTransforms_0) (cl-defgeneric jm_getParentTransforms_0 (this)))
(cl-defmethod jm_getParentTransforms_0 ((this TransformInfoObjectConfigInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getParentTransforms")))

    
(unless (fboundp 'jm_getGroupTransforms_0) (cl-defgeneric jm_getGroupTransforms_0 (this)))
(cl-defmethod jm_getGroupTransforms_0 ((this TransformInfoObjectConfigInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getGroupTransforms")))

    
(unless (fboundp 'jm_getOutputTypeName_0) (cl-defgeneric jm_getOutputTypeName_0 (this)))
(cl-defmethod jm_getOutputTypeName_0 ((this TransformInfoObjectConfigInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getOutputTypeName")))

    
(unless (fboundp 'jm_setOutputTypeName_1) (cl-defgeneric jm_setOutputTypeName_1 (this p1)))
(cl-defmethod jm_setOutputTypeName_1 ((this TransformInfoObjectConfigInterface) l_value)
  (JR.throw (JR.newException "AbstractMethodError" "setOutputTypeName")))

    
(unless (fboundp 'jm_getInputOutputTypeName_0) (cl-defgeneric jm_getInputOutputTypeName_0 (this)))
(cl-defmethod jm_getInputOutputTypeName_0 ((this TransformInfoObjectConfigInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getInputOutputTypeName")))

    
(unless (fboundp 'jm_getInputOutputTypeFile_0) (cl-defgeneric jm_getInputOutputTypeFile_0 (this)))
(cl-defmethod jm_getInputOutputTypeFile_0 ((this TransformInfoObjectConfigInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getInputOutputTypeFile")))

    
(unless (fboundp 'jm_getImportUriPath_0) (cl-defgeneric jm_getImportUriPath_0 (this)))
(cl-defmethod jm_getImportUriPath_0 ((this TransformInfoObjectConfigInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getImportUriPath")))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this TransformInfoObjectConfigInterface))
  (JR.throw (JR.newException "AbstractMethodError" "toString")))
(JR.inheritStatics "TransformInfoObjectConfigInterface" "DomDocumentMappingInterface")


(JR.classPackage "TransformInfoObjectConfigInterface" "org.allbinary.logic.visual.transform.info.objectConfig")

