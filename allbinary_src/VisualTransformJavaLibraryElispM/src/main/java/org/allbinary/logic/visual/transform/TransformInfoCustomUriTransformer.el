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

(defclass TransformInfoCustomUriTransformer (BasicTransformer)
  ())

    
(defun TransformInfoCustomUriTransformer.jnew_2 (l_abeClientInformation l_transformInfoInterface)
  (let ((this (make-instance 'TransformInfoCustomUriTransformer)))
    (TransformInfoCustomUriTransformer.jinit_2 this l_abeClientInformation l_transformInfoInterface)
    this))

(defun TransformInfoCustomUriTransformer.jinit_2 (this l_abeClientInformation l_transformInfoInterface)
  (let (l_transformInfoObjectConfigInterface)
    (cl-block jreturn
        (progn (JR.superInit "BasicTransformer" 2 this l_abeClientInformation l_transformInfoInterface) nil)
        (setf l_transformInfoObjectConfigInterface (jm_getInstance_2 (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) l_abeClientInformation l_transformInfoInterface))
        (jm_setURIResolver_1 this (CustomUriResolver.jnew_2 (jm_getImportUriPath_0 l_transformInfoObjectConfigInterface) (jm_getURIResolver_0 this)))))
  this)
(JR.inheritStatics "TransformInfoCustomUriTransformer" "BasicTransformer")


(JR.classPackage "TransformInfoCustomUriTransformer" "org.allbinary.logic.visual.transform")

