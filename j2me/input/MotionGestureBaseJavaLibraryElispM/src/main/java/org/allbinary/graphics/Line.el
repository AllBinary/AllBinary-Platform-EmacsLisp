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
;;;; package org.allbinary.graphics

(defclass Line (JObject)
  ((f_p1 :initform nil)
   (f_p2 :initform nil)
   (f_deltaX :initform 0.0)
   (f_deltaY :initform 0.0)))

    
(defun Line.jnew_2 (l_p1 l_p2)
  (let ((this (make-instance 'Line)))
    (Line.jinit_2 this l_p1 l_p2)
    this))

(defun Line.jinit_2 (this l_p1 l_p2)
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_p1) (slot-value (PointFactory.jm_getInstance_0) 'f_ZERO_ZERO))
        (setf (JR.lexicalField this 'f_p2) (JR.lexicalField this 'f_p1))
        (jm_setP1_1 this l_p1)
        (jm_setP2_1 this l_p2)))
  this)

    
(unless (fboundp 'jm_getGradient_0) (cl-defgeneric jm_getGradient_0 (this)))
(cl-defmethod jm_getGradient_0 ((this Line))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (/ (jm_getDeltaY_0 this) (jm_getDeltaX_0 this))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this Line))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_deltaX) (- (float (jm_getX_0 (jm_getP1_0 this))) (float (jm_getX_0 (jm_getP2_0 this)))))
        (setf (JR.lexicalField this 'f_deltaY) (- (float (jm_getY_0 (jm_getP1_0 this))) (float (jm_getY_0 (jm_getP2_0 this))))))))

    
(unless (fboundp 'jm_getDeltaX_0) (cl-defgeneric jm_getDeltaX_0 (this)))
(cl-defmethod jm_getDeltaX_0 ((this Line))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_deltaX)))))

    
(unless (fboundp 'jm_getDeltaY_0) (cl-defgeneric jm_getDeltaY_0 (this)))
(cl-defmethod jm_getDeltaY_0 ((this Line))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_deltaY)))))

    
(unless (fboundp 'jm_getP1_0) (cl-defgeneric jm_getP1_0 (this)))
(cl-defmethod jm_getP1_0 ((this Line))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_p1)))))

    
(unless (fboundp 'jm_getP2_0) (cl-defgeneric jm_getP2_0 (this)))
(cl-defmethod jm_getP2_0 ((this Line))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_p2)))))

    
(unless (fboundp 'jm_setP1_1) (cl-defgeneric jm_setP1_1 (this p1)))
(cl-defmethod jm_setP1_1 ((this Line) l_p1)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_p1) l_p1)
        (jm_update_0 this))))

    
(unless (fboundp 'jm_setP2_1) (cl-defgeneric jm_setP2_1 (this p1)))
(cl-defmethod jm_setP2_1 ((this Line) l_p2)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_p2) l_p2)
        (jm_update_0 this))))


(JR.classPackage "Line" "org.allbinary.graphics")

