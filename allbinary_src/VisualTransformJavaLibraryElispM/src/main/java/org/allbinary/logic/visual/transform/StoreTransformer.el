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

(defclass StoreTransformer (BasicTransformer)
  ())

    
(defun StoreTransformer.jnew_2 (l_abeClientInformation l_transformInfoInterface)
  (let ((this (make-instance 'StoreTransformer)))
    (StoreTransformer.jinit_2 this l_abeClientInformation l_transformInfoInterface)
    this))

(defun StoreTransformer.jinit_2 (this l_abeClientInformation l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicTransformer" 2 this l_abeClientInformation l_transformInfoInterface) nil)
        (jm_setURIResolver_1 this (StoreUriResolver.jnew_2 (jm_getTransformInfoInterface_0 this) (jm_getURIResolver_0 this)))))
  this)
(JR.inheritStatics "StoreTransformer" "BasicTransformer")


(JR.classPackage "StoreTransformer" "org.allbinary.logic.visual.transform")

