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

(defclass TransformInfoHttpStoreNoManipulation (TransformInfoHttpStore)
  ())

    
(defun TransformInfoHttpStoreNoManipulation.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'TransformInfoHttpStoreNoManipulation)))
    (TransformInfoHttpStoreNoManipulation.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun TransformInfoHttpStoreNoManipulation.jinit_2 (this l_propertiesHashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TransformInfoHttpStore" 2 this l_propertiesHashMap l_pageContext) nil)))
  this)

    
(unless (fboundp 'jm_setObjectConfigFile_1) (cl-defgeneric jm_setObjectConfigFile_1 (this p1)))
(cl-defmethod jm_setObjectConfigFile_1 ((this TransformInfoHttpStoreNoManipulation) l_value)
  (let ()
    (cl-block jreturn
        (jm_setObjectConfigFileName_1 this l_value)
        (jm_setObjectConfigInterface_1 this (jm_getInstance_2 (TransformInfoObjectConfigNoManipulationFactory.jm_getInstance_0) this (jm_getObjectConfigFilePath_0 this))))))

    
(unless (fboundp 'jm_setObjectConfig_1) (cl-defgeneric jm_setObjectConfig_1 (this p1)))
(cl-defmethod jm_setObjectConfig_1 ((this TransformInfoHttpStoreNoManipulation) l_value)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" "Should not set from config")))))
(JR.inheritStatics "TransformInfoHttpStoreNoManipulation" "TransformInfoHttpStore")


(JR.classPackage "TransformInfoHttpStoreNoManipulation" "org.allbinary.logic.visual.transform.info")

