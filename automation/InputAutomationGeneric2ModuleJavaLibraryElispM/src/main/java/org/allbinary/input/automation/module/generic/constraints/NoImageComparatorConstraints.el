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
;;;; package org.allbinary.input.automation.module.generic.constraints

(defclass NoImageComparatorConstraints (ImageComparatorConstraints)
  ())

    
(defun NoImageComparatorConstraints.jnew_0 ()
  (let ((this (make-instance 'NoImageComparatorConstraints)))
    (NoImageComparatorConstraints.jinit_0 this)
    this))

(defun NoImageComparatorConstraints.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ImageComparatorConstraints" 1 this 1) nil)
        (jm_setMaxNonMatchingPixelDeltas_1 this (Integer.jstatic_MAX_VALUE))))
  this)

    
(unless (fboundp 'jm_isColorAllowed_3) (cl-defgeneric jm_isColorAllowed_3 (this p1 p2 p3)))
(cl-defmethod jm_isColorAllowed_3 ((this NoImageComparatorConstraints) l_frame l_point l_color)
  (if (or (and l_point (with-no-warnings (cl-next-method-p)) (cl-find-class 'GPoint) (not (JR.instanceOf l_point 'GPoint))) (and l_color (with-no-warnings (cl-next-method-p)) (cl-find-class 'Color) (not (JR.instanceOf l_color 'Color)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t)))))

    
(unless (fboundp 'jm_isImageValid_1) (cl-defgeneric jm_isImageValid_1 (this p1)))
(cl-defmethod jm_isImageValid_1 ((this NoImageComparatorConstraints) l_bufferedImage)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))
(JR.inheritStatics "NoImageComparatorConstraints" "ImageComparatorConstraints")


(JR.classPackage "NoImageComparatorConstraints" "org.allbinary.input.automation.module.generic.constraints")

