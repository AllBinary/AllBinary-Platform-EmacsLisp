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
;;;; package org.allbinary.game.layer.hud.basic

;super.paint(graphics, positionString, currentPostString, offset2, offset);
(defclass PositionWidget (BasicHud)
  ((f_position :initform 0)
   (f_positionString :initform nil)))

    
(defun PositionWidget.jnew_4 (l_position l_location l_direction l_basicColor)
  (let ((this (make-instance 'PositionWidget)))
    (PositionWidget.jinit_4 this l_position l_location l_direction l_basicColor)
    this))

(defun PositionWidget.jinit_4 (this l_position l_location l_direction l_basicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicHud" 4 this l_location l_direction 2 l_basicColor)
    
    (setf (slot-value this 'f_positionString) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) nil)
        (setf (JR.lexicalField this 'f_updateMaxHeight) 10)
        (setf (JR.lexicalField this 'f_updateMaxWidth) 40)))
  this)

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this PositionWidget))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_position)))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this PositionWidget) l_position)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_position) l_position)
        (setf (JR.lexicalField this 'f_positionString) (PositionWidget.jm_toString_1 (jm_get_0 this))))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this PositionWidget) l_graphics)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicHud) (function jm_paintString_2) this l_graphics (JR.lexicalField this 'f_positionString)))))

    
(defun PositionWidget.jm_toString_1 (l_position)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.str l_position))
        (if (= l_position 1)
            (progn
            (jm_append_1 l_stringBuffer "st"))
            (if (= l_position 2)
            (progn
            (jm_append_1 l_stringBuffer "nd"))
            (if (= l_position 3)
            (progn
            (jm_append_1 l_stringBuffer "rd"))
            (progn
            (jm_append_1 l_stringBuffer "th")))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))
(JR.inheritStatics "PositionWidget" "BasicHud")


(JR.classPackage "PositionWidget" "org.allbinary.game.layer.hud.basic")

