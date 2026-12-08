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
;;;; package org.allbinary.vector

(defclass VectorInfo (JObject)
  ((f_width :initform 0)
   (f_height :initform 0)
   (f_points :initform nil)
   (f_totalFrames :initform 0)))

    
(defun VectorInfo.jnew_4 (l_width l_height l_points l_totalFrames)
  (let ((this (make-instance 'VectorInfo)))
    (VectorInfo.jinit_4 this l_width l_height l_points l_totalFrames)
    this))

(defun VectorInfo.jinit_4 (this l_width l_height l_points l_totalFrames)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_width) l_width)
        (setf (JR.lexicalField this 'f_height) l_height)
        (setf (JR.lexicalField this 'f_points) l_points)
        (setf (JR.lexicalField this 'f_totalFrames) l_totalFrames)))
  this)

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this VectorInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_width)))))

    
(unless (fboundp 'jm_setWidth_1) (cl-defgeneric jm_setWidth_1 (this p1)))
(cl-defmethod jm_setWidth_1 ((this VectorInfo) l_width)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_width) l_width))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this VectorInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_height)))))

    
(unless (fboundp 'jm_setHeight_1) (cl-defgeneric jm_setHeight_1 (this p1)))
(cl-defmethod jm_setHeight_1 ((this VectorInfo) l_height)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_height) l_height))))

    
(unless (fboundp 'jm_getPoints_0) (cl-defgeneric jm_getPoints_0 (this)))
(cl-defmethod jm_getPoints_0 ((this VectorInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_points)))))

    
(unless (fboundp 'jm_setPoints_1) (cl-defgeneric jm_setPoints_1 (this p1)))
(cl-defmethod jm_setPoints_1 ((this VectorInfo) l_points)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_points) l_points))))

    
(unless (fboundp 'jm_getTotalFrames_0) (cl-defgeneric jm_getTotalFrames_0 (this)))
(cl-defmethod jm_getTotalFrames_0 ((this VectorInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalFrames)))))

    
(unless (fboundp 'jm_setTotalFrames_1) (cl-defgeneric jm_setTotalFrames_1 (this p1)))
(cl-defmethod jm_setTotalFrames_1 ((this VectorInfo) l_totalFrames)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalFrames) l_totalFrames))))


(JR.classPackage "VectorInfo" "org.allbinary.vector")

