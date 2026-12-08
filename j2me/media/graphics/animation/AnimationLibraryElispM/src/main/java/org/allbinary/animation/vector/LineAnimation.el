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
;;;; package org.allbinary.animation.vector

(defclass LineAnimation (Animation)
  ((f_newLine :initform nil)
   (f_tempLine :initform nil)
   (f_line :initform nil)))

(JR.registerInterfaces (quote LineAnimation) (quote (ColorCompositeInterface PositionInterface )))

    
(defun LineAnimation.jnew_1 (l_basicColor)
  (let ((this (make-instance 'LineAnimation)))
    (LineAnimation.jinit_1 this l_basicColor)
    this))

(defun LineAnimation.jinit_1 (this l_basicColor)
  (JR.superInit "Animation" 0 this)
    (setf (slot-value this 'f_newLine) (JR.newArray 0 2 2))
    (setf (slot-value this 'f_tempLine) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY_ARRAY))
    (setf (slot-value this 'f_line) (JR.newArray 0 2 2))
  (let ()
    (cl-block jreturn
        (jm_setBasicColorP_1 this l_basicColor)))
  this)

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this LineAnimation) l_x l_y)
  (let ()
    (cl-block jreturn
        (setf (aref (aref (JR.lexicalField this 'f_newLine) 0) 0) l_x)
        (setf (aref (aref (JR.lexicalField this 'f_newLine) 0) 1) l_y)
        (setf (aref (aref (JR.lexicalField this 'f_newLine) 1) 0) l_x)
        (setf (aref (aref (JR.lexicalField this 'f_newLine) 1) 1) l_y)
        (setf (JR.lexicalField this 'f_tempLine) (JR.lexicalField this 'f_line))
        (setf (JR.lexicalField this 'f_line) (JR.lexicalField this 'f_newLine))
        (setf (JR.lexicalField this 'f_newLine) (JR.lexicalField this 'f_tempLine)))))

    
(unless (fboundp 'jm_setPosition_3) (cl-defgeneric jm_setPosition_3 (this p1 p2 p3)))
(cl-defmethod jm_setPosition_3 ((this LineAnimation) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (setf (aref (aref (JR.lexicalField this 'f_newLine) 0) 0) (aref (aref (JR.lexicalField this 'f_line) 1) 0))
        (setf (aref (aref (JR.lexicalField this 'f_newLine) 0) 1) (aref (aref (JR.lexicalField this 'f_line) 1) 1))
        (setf (aref (aref (JR.lexicalField this 'f_newLine) 1) 0) l_x)
        (setf (aref (aref (JR.lexicalField this 'f_newLine) 1) 1) l_y)
        (setf (JR.lexicalField this 'f_tempLine) (JR.lexicalField this 'f_line))
        (setf (JR.lexicalField this 'f_line) (JR.lexicalField this 'f_newLine))
        (setf (JR.lexicalField this 'f_newLine) (JR.lexicalField this 'f_tempLine)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this LineAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_currentLine)
    (cl-block jreturn
        (setf l_currentLine (JR.lexicalField this 'f_line))
        (jm_setBasicColorP3_3 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this) (jm_getColor_0 this))
        (jm_drawLine_4 l_graphics (aref (aref l_currentLine 0) 0) (aref (aref l_currentLine 0) 1) (aref (aref l_currentLine 1) 0) (aref (aref l_currentLine 1) 1))))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this LineAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this LineAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Animation) (function jm_getBasicColorP_0) this)))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this LineAnimation) l_basicColor)
  (if (or (and l_basicColor (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicColor) (not (JR.instanceOf l_basicColor 'BasicColor)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Animation) (function jm_setBasicColorP_1) this l_basicColor)))))
(JR.inheritStatics "LineAnimation" "Animation")
(JR.inheritStatics "LineAnimation" "ColorCompositeInterface")
(JR.inheritStatics "LineAnimation" "PositionInterface")


(JR.classPackage "LineAnimation" "org.allbinary.animation.vector")

