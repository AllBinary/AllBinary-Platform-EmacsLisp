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

(defclass BaseScalable (JObject)
  ())

(JR.registerInterfaces (quote BaseScalable) (quote (ScalableListener )))

(defun BaseScalable.jnew_0 ()
  (let ((this (make-instance 'BaseScalable)))
    (BaseScalable.jinit_0 this)
    this))

(defun BaseScalable.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getRatio_1) (cl-defgeneric jm_getRatio_1 (this p1)))
(cl-defmethod jm_getRatio_1 ((this BaseScalable) l_ratio)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 1.0))))

    
(unless (fboundp 'jm_getLeft_1) (cl-defgeneric jm_getLeft_1 (this p1)))
(cl-defmethod jm_getLeft_1 ((this BaseScalable) l_xOffset)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getTop_1) (cl-defgeneric jm_getTop_1 (this p1)))
(cl-defmethod jm_getTop_1 ((this BaseScalable) l_yOffset)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_scale_1) (cl-defgeneric jm_scale_1 (this p1)))
(cl-defmethod jm_scale_1 ((this BaseScalable) l_ratio)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "BaseScalable" "ScalableListener")


(JR.classPackage "BaseScalable" "org.allbinary.graphics.displayable")

