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

(defclass NoMotionRectangleConstraints (MotionRectangleConstraints)
  ())

    
(defun NoMotionRectangleConstraints.jnew_0 ()
  (let ((this (make-instance 'NoMotionRectangleConstraints)))
    (NoMotionRectangleConstraints.jinit_0 this)
    this))

(defun NoMotionRectangleConstraints.jinit_0 (this)
  (JR.superInit "MotionRectangleConstraints" 0 this)
  (let ()
    (cl-block jreturn
        (jm_setMinDimension_1 this (Dimension.jnew_2 0 0))
        (jm_setMinArea_1 this 0)
        (jm_setMaxDimension_1 this (Dimension.jnew_2 (Integer.jstatic_MAX_VALUE) (Integer.jstatic_MAX_VALUE)))
        (jm_setMaxMotionRectangles_1 this (Integer.jstatic_MAX_VALUE))))
  this)

    
(unless (fboundp 'jm_isValid_3) (cl-defgeneric jm_isValid_3 (this p1 p2 p3)))
(cl-defmethod jm_isValid_3 ((this NoMotionRectangleConstraints) l_frame l_bufferedImage l_rectangle)
  (if (or (and l_frame (with-no-warnings (cl-next-method-p)) (cl-find-class 'Long) (not (JR.instanceOf l_frame 'Long))) (and l_rectangle (with-no-warnings (cl-next-method-p)) (cl-find-class 'Rectangle) (not (JR.instanceOf l_rectangle 'Rectangle)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t)))))
(JR.inheritStatics "NoMotionRectangleConstraints" "MotionRectangleConstraints")


(JR.classPackage "NoMotionRectangleConstraints" "org.allbinary.input.automation.module.generic.constraints")

