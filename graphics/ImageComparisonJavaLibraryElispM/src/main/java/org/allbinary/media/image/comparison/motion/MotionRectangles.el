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
;;;; package org.allbinary.media.image.comparison.motion

(defclass MotionRectangles (JObject)
  ((f_name :initform nil)
   (f_rectangleVector :initform nil)
   (f_imageComparisonResult :initform nil)
   (f_MAX_PIXEL_DISTANCE_THRESHOLD :initform 0)))

    
(defun MotionRectangles.jnew_2 (l_name l_imageComparisonResult)
  (let ((this (make-instance 'MotionRectangles)))
    (MotionRectangles.jinit_2 this l_name l_imageComparisonResult)
    this))

(defun MotionRectangles.jinit_2 (this l_name l_imageComparisonResult)
    
    
    
    (setf (slot-value this 'f_MAX_PIXEL_DISTANCE_THRESHOLD) 2)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name)
        (jm_setImageComparisonResult_1 this l_imageComparisonResult)
        (jm_setVector_1 this (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_getVector_0) (cl-defgeneric jm_getVector_0 (this)))
(cl-defmethod jm_getVector_0 ((this MotionRectangles))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rectangleVector)))))

    
(unless (fboundp 'jm_setVector_1) (cl-defgeneric jm_setVector_1 (this p1)))
(cl-defmethod jm_setVector_1 ((this MotionRectangles) l_rectangleVector)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rectangleVector) l_rectangleVector))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this MotionRectangles))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getImageComparisonResult_0) (cl-defgeneric jm_getImageComparisonResult_0 (this)))
(cl-defmethod jm_getImageComparisonResult_0 ((this MotionRectangles))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageComparisonResult)))))

    
(unless (fboundp 'jm_setImageComparisonResult_1) (cl-defgeneric jm_setImageComparisonResult_1 (this p1)))
(cl-defmethod jm_setImageComparisonResult_1 ((this MotionRectangles) l_imageComparisonResult)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageComparisonResult) l_imageComparisonResult))))


(JR.classPackage "MotionRectangles" "org.allbinary.media.image.comparison.motion")

