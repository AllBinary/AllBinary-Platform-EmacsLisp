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
;;;; package org.allbinary.logic.visual.transform.info.objectConfig

(defclass TransformInfoObjectConfigAndManipulatorFactoryBase (JObject)
  ((f_commonStrings :initform nil)))

(JR.registerInterfaces (quote TransformInfoObjectConfigAndManipulatorFactoryBase) (quote (TransformInfoObjectConfigAndManipulatorFactoryInterface )))

(defun TransformInfoObjectConfigAndManipulatorFactoryBase.jnew_0 ()
  (let ((this (make-instance 'TransformInfoObjectConfigAndManipulatorFactoryBase)))
    (TransformInfoObjectConfigAndManipulatorFactoryBase.jinit_0 this)
    this))

(defun TransformInfoObjectConfigAndManipulatorFactoryBase.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  this)

    
(JR.defmethod jm_getInstance_3 ((this TransformInfoObjectConfigAndManipulatorFactoryBase) l_abeClientInformation l_transformInfoInterface l_objectConfigFileAbPath)
  (JR.overload (list
    (list (lambda ( l_abeClientInformation l_transformInfoInterface l_objectConfigFileAbPath) 
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException"))))) (list "L:AbeClientInformationInterface" "L:TransformInfoInterface" "L:AbPath"))
    (list (lambda ( l_abeClientInformation l_transformInfoInterface l_document) 
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException"))))) (list "L:AbeClientInformationInterface" "L:TransformInfoInterface" "L:Document"))) l_abeClientInformation l_transformInfoInterface l_objectConfigFileAbPath))

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this TransformInfoObjectConfigAndManipulatorFactoryBase) l_abeClientInformation l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    (JR.inheritStatics "TransformInfoObjectConfigAndManipulatorFactoryBase" "TransformInfoObjectConfigAndManipulatorFactoryInterface")


(JR.classPackage "TransformInfoObjectConfigAndManipulatorFactoryBase" "org.allbinary.logic.visual.transform.info.objectConfig")

