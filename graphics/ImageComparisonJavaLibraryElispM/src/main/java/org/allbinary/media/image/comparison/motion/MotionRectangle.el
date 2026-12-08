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

(defclass MotionRectangle (JObject)
  ((f_rectangle :initform nil)
   (f_pixelDeltaVector :initform nil)))

(JR.registerInterfaces (quote MotionRectangle) (quote (Cloneable )))

    
(defun MotionRectangle.jnew_1 (l_rectangle)
  (let ((this (make-instance 'MotionRectangle)))
    (MotionRectangle.jinit_1 this l_rectangle)
    this))

(defun MotionRectangle.jinit_1 (this l_rectangle)
    
    
  (let ()
    (cl-block jreturn
        (jm_setRectangle_1 this l_rectangle)
        (jm_setPixelDeltaVector_1 this (BasicArrayListD.jnew_0))))
  this)

    
(unless (fboundp 'jm_getRectangle_0) (cl-defgeneric jm_getRectangle_0 (this)))
(cl-defmethod jm_getRectangle_0 ((this MotionRectangle))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_rectangle)))))

    
(unless (fboundp 'jm_setRectangle_1) (cl-defgeneric jm_setRectangle_1 (this p1)))
(cl-defmethod jm_setRectangle_1 ((this MotionRectangle) l_rectangle)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_rectangle) l_rectangle))))

    
(unless (fboundp 'jm_getPixelDeltaVector_0) (cl-defgeneric jm_getPixelDeltaVector_0 (this)))
(cl-defmethod jm_getPixelDeltaVector_0 ((this MotionRectangle))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_pixelDeltaVector)))))

    
(unless (fboundp 'jm_setPixelDeltaVector_1) (cl-defgeneric jm_setPixelDeltaVector_1 (this p1)))
(cl-defmethod jm_setPixelDeltaVector_1 ((this MotionRectangle) l_pixelDeltaVector)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pixelDeltaVector) l_pixelDeltaVector))))

    
(unless (fboundp 'jm_clone_0) (cl-defgeneric jm_clone_0 (this)))
(cl-defmethod jm_clone_0 ((this MotionRectangle))
  (let (l_motionRectangle)
    (cl-block jreturn
        (setf l_motionRectangle (MotionRectangle.jnew_1 (jm_clone_0 (jm_getRectangle_0 this))))
        (jm_setPixelDeltaVector_1 l_motionRectangle (jm_clone_0 (jm_getPixelDeltaVector_0 this)))
        (cl-return-from jreturn l_motionRectangle))))
(JR.inheritStatics "MotionRectangle" "Cloneable")


(JR.classPackage "MotionRectangle" "org.allbinary.media.image.comparison.motion")

