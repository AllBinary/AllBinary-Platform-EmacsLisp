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

(defclass TransformInfoObjectConfigAndManipulatorFactoryInterface (JObject)
  ())

(defun TransformInfoObjectConfigAndManipulatorFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'TransformInfoObjectConfigAndManipulatorFactoryInterface)))
    (TransformInfoObjectConfigAndManipulatorFactoryInterface.jinit_0 this)
    this))

(defun TransformInfoObjectConfigAndManipulatorFactoryInterface.jinit_0 (this)
  this)

    
(JR.defmethod jm_getInstance_3 ((this TransformInfoObjectConfigAndManipulatorFactoryInterface) l_abeClientInformation l_transformInfoInterface l_objectConfigFileAbPath)
  (JR.overload (list
    (list (lambda ( l_abeClientInformation l_transformInfoInterface l_objectConfigFileAbPath) (JR.throw (JR.newException "AbstractMethodError" "getInstance"))) (list "L:AbeClientInformationInterface" "L:TransformInfoInterface" "L:AbPath"))
    (list (lambda ( l_abeClientInformation l_transformInfoInterface l_document) (JR.throw (JR.newException "AbstractMethodError" "getInstance"))) (list "L:AbeClientInformationInterface" "L:TransformInfoInterface" "L:Document"))) l_abeClientInformation l_transformInfoInterface l_objectConfigFileAbPath))

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this TransformInfoObjectConfigAndManipulatorFactoryInterface) l_abeClientInformation l_transformInfoInterface)
  (JR.throw (JR.newException "AbstractMethodError" "getInstance")))

    

(JR.classPackage "TransformInfoObjectConfigAndManipulatorFactoryInterface" "org.allbinary.logic.visual.transform.info.objectConfig")

