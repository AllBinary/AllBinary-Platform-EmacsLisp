;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(defclass CustomMapGeneratorBase (JObject)
  ())

(defun CustomMapGeneratorBase.jnew_0 ()
  (let ((this (make-instance 'CustomMapGeneratorBase)))
    (CustomMapGeneratorBase.jinit_0 this)
    this))

(defun CustomMapGeneratorBase.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_copyMapIntoCustomMap_0) (cl-defgeneric jm_copyMapIntoCustomMap_0 (this)))
(cl-defmethod jm_copyMapIntoCustomMap_0 ((this CustomMapGeneratorBase))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getCustomMapArray_0) (cl-defgeneric jm_getCustomMapArray_0 (this)))
(cl-defmethod jm_getCustomMapArray_0 ((this CustomMapGeneratorBase))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY_ARRAY)))))

    
(unless (fboundp 'jm_getCustomType_3) (cl-defgeneric jm_getCustomType_3 (this p1 p2 p3)))
(cl-defmethod jm_getCustomType_3 ((this CustomMapGeneratorBase) l_column l_row l_currentType)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))


(JR.classPackage "CustomMapGeneratorBase" "org.allbinary.media.graphics.geography.map.racetrack")

