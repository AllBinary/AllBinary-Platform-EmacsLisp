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

(defclass LapWidget (BasicHud)
  ((f_LAP_STR :initform nil)
   (f_OF_STR :initform nil)
   (f_string :initform nil)))

    
(defun LapWidget.jnew_3 (l_location l_direction l_basicColor)
  (let ((this (make-instance 'LapWidget)))
    (LapWidget.jinit_3 this l_location l_direction l_basicColor)
    this))

(defun LapWidget.jinit_3 (this l_location l_direction l_basicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicHud" 4 this l_location l_direction 2 l_basicColor)
    (setf (slot-value this 'f_LAP_STR) "Lap ")
    (setf (slot-value this 'f_OF_STR) " of ")
    (setf (slot-value this 'f_string) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)) nil)
        (setf (JR.lexicalField this 'f_updateMaxHeight) 15)
        (setf (JR.lexicalField this 'f_updateMaxWidth) 40)))
  this)

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this LapWidget) l_lapInfo)
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_LAP_STR))
        (jm_appendint_1 l_stringBuffer (jm_getCurrentLap_0 l_lapInfo))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_OF_STR))
        (jm_appendint_1 l_stringBuffer (jm_getTotalLaps_0 l_lapInfo))
        (setf (JR.lexicalField this 'f_string) (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this LapWidget) l_graphics)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote BasicHud) (function jm_paintString_2) this l_graphics (JR.lexicalField this 'f_string)))))
(JR.inheritStatics "LapWidget" "BasicHud")


(JR.classPackage "LapWidget" "org.allbinary.game.layer.hud.basic")

