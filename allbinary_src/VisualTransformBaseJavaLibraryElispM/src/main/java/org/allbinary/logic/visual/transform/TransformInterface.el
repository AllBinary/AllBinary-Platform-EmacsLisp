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
;;;; package org.allbinary.logic.visual.transform

(defclass TransformInterface (JObject)
  ())

(JR.registerInterfaces (quote TransformInterface) (quote (DomDocumentMappingInterface CompositeTransformInfoInterface )))

(defun TransformInterface.jnew_0 ()
  (let ((this (make-instance 'TransformInterface)))
    (TransformInterface.jinit_0 this)
    this))

(defun TransformInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getTypeId_0) (cl-defgeneric jm_getTypeId_0 (this)))
(cl-defmethod jm_getTypeId_0 ((this TransformInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTypeId")))

    
(unless (fboundp 'jm_setTransformDocumentInterface_1) (cl-defgeneric jm_setTransformDocumentInterface_1 (this p1)))
(cl-defmethod jm_setTransformDocumentInterface_1 ((this TransformInterface) l_viewDocumentInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setTransformDocumentInterface")))

    
(unless (fboundp 'jm_getTransformDocumentInterface_0) (cl-defgeneric jm_getTransformDocumentInterface_0 (this)))
(cl-defmethod jm_getTransformDocumentInterface_0 ((this TransformInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTransformDocumentInterface")))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this TransformInterface))
  (JR.throw (JR.newException "AbstractMethodError" "view")))
(JR.inheritStatics "TransformInterface" "DomDocumentMappingInterface")
(JR.inheritStatics "TransformInterface" "CompositeTransformInfoInterface")


(JR.classPackage "TransformInterface" "org.allbinary.logic.visual.transform")

