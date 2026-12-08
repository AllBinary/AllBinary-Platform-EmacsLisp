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
;;;; package org.allbinary.logic.visual.transform.info

(defclass TransformInfoInterfaceView (JObject)
  ((f_transformInfoInterface :initform nil)))

(JR.registerInterfaces (quote TransformInfoInterfaceView) (quote (DomNodeInterface )))

    
(defun TransformInfoInterfaceView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'TransformInfoInterfaceView)))
    (TransformInfoInterfaceView.jinit_1 this l_transformInfoInterface)
    this))

(defun TransformInfoInterfaceView.jinit_1 (this l_transformInfoInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_transformInfoInterface) l_transformInfoInterface)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this TransformInfoInterfaceView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (TransformInfoData.jm_getInstance_0) 'f_NAME) (jm_toHashMap_0 (JR.lexicalField this 'f_transformInfoInterface)))))))
(JR.inheritStatics "TransformInfoInterfaceView" "DomNodeInterface")


(JR.classPackage "TransformInfoInterfaceView" "org.allbinary.logic.visual.transform.info")

