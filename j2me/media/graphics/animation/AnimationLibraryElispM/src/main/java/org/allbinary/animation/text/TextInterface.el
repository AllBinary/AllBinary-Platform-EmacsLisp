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
;;;; package org.allbinary.animation.text

(defclass TextInterface (JObject)
  ())

(defun TextInterface.jnew_0 ()
  (let ((this (make-instance 'TextInterface)))
    (TextInterface.jinit_0 this)
    this))

(defun TextInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_setTextWithOnMeasure_2) (cl-defgeneric jm_setTextWithOnMeasure_2 (this p1 p2)))
(cl-defmethod jm_setTextWithOnMeasure_2 ((this TextInterface) l_text l_textChangeListener)
  (JR.throw (JR.newException "AbstractMethodError" "setTextWithOnMeasure")))

    
(unless (fboundp 'jm_getText_0) (cl-defgeneric jm_getText_0 (this)))
(cl-defmethod jm_getText_0 ((this TextInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getText")))

    
(unless (fboundp 'jm_setText_1) (cl-defgeneric jm_setText_1 (this p1)))
(cl-defmethod jm_setText_1 ((this TextInterface) l_text)
  (JR.throw (JR.newException "AbstractMethodError" "setText")))

    
(unless (fboundp 'jm_getFontHeight_0) (cl-defgeneric jm_getFontHeight_0 (this)))
(cl-defmethod jm_getFontHeight_0 ((this TextInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getFontHeight")))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this TextInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getWidth")))


(JR.classPackage "TextInterface" "org.allbinary.animation.text")

