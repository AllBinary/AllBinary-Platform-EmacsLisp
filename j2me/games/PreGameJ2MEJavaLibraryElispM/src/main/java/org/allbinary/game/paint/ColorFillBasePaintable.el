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
;;;; package org.allbinary.game.paint

(defclass ColorFillBasePaintable (Paintable)
  ((f_basicColor :initform nil)
   (f_colorP :initform 0)))

(JR.registerInterfaces (quote ColorFillBasePaintable) (quote (ColorCompositeInterface )))

    
(defun ColorFillBasePaintable.jnew_1 (l_basicColor)
  (let ((this (make-instance 'ColorFillBasePaintable)))
    (ColorFillBasePaintable.jinit_1 this l_basicColor)
    this))

(defun ColorFillBasePaintable.jinit_1 (this l_basicColor)
  (JR.superInit "Paintable" 0 this)
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))
    
  (let ()
    (cl-block jreturn
        (jm_setBasicColorP_1 this l_basicColor)))
  this)

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this ColorFillBasePaintable) l_basicColor)
  (if (or (and l_basicColor (with-no-warnings (cl-next-method-p)) (cl-find-class 'BasicColor) (not (JR.instanceOf l_basicColor 'BasicColor)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor)
        (jm_setColor_1 this (jm_intValue_0 (jm_getBasicColorP_0 this)))))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this ColorFillBasePaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicColor)))))

    
(unless (fboundp 'jm_getColor_0) (cl-defgeneric jm_getColor_0 (this)))
(cl-defmethod jm_getColor_0 ((this ColorFillBasePaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_colorP)))))

    
(unless (fboundp 'jm_setColor_1) (cl-defgeneric jm_setColor_1 (this p1)))
(cl-defmethod jm_setColor_1 ((this ColorFillBasePaintable) l_color)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_colorP) l_color))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this ColorFillBasePaintable) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))
(JR.inheritStatics "ColorFillBasePaintable" "Paintable")
(JR.inheritStatics "ColorFillBasePaintable" "ColorCompositeInterface")


(JR.classPackage "ColorFillBasePaintable" "org.allbinary.game.paint")

