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
;;;; package org.allbinary.graphics.displayable

(defclass ScalableListener (JObject)
  ())

(defun ScalableListener.jnew_0 ()
  (let ((this (make-instance 'ScalableListener)))
    (ScalableListener.jinit_0 this)
    this))

(defun ScalableListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getRatio_1) (cl-defgeneric jm_getRatio_1 (this p1)))
(cl-defmethod jm_getRatio_1 ((this ScalableListener) l_ratio)
  (JR.throw (JR.newException "AbstractMethodError" "getRatio")))

    
(unless (fboundp 'jm_getLeft_1) (cl-defgeneric jm_getLeft_1 (this p1)))
(cl-defmethod jm_getLeft_1 ((this ScalableListener) l_xOffset)
  (JR.throw (JR.newException "AbstractMethodError" "getLeft")))

    
(unless (fboundp 'jm_getTop_1) (cl-defgeneric jm_getTop_1 (this p1)))
(cl-defmethod jm_getTop_1 ((this ScalableListener) l_yOffset)
  (JR.throw (JR.newException "AbstractMethodError" "getTop")))

    
(unless (fboundp 'jm_scale_1) (cl-defgeneric jm_scale_1 (this p1)))
(cl-defmethod jm_scale_1 ((this ScalableListener) l_ratio)
  (JR.throw (JR.newException "AbstractMethodError" "scale")))


(JR.classPackage "ScalableListener" "org.allbinary.graphics.displayable")

