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
;;;; package org.allbinary.game.ag.layer.hud.basic.score

(defclass ScoreHudWidget (NumberStringHud)
  ())

    
(defun ScoreHudWidget.jm_getInstance_3 (l_maxscore l_location l_direction)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ScoreHudWidget.jnew_5 l_maxscore l_location l_direction 2 (slot-value (BasicColorFactory.jm_getInstance_0) 'f_GREY))))))

    
(defun ScoreHudWidget.jnew_5 (l_maxscore l_location l_direction l_bufferZone l_basicColor)
  (let ((this (make-instance 'ScoreHudWidget)))
    (ScoreHudWidget.jinit_5 this l_maxscore l_location l_direction l_bufferZone l_basicColor)
    this))

(defun ScoreHudWidget.jinit_5 (this l_maxscore l_location l_direction l_bufferZone l_basicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "NumberStringHud" 6 this "Pts " l_maxscore l_location l_direction l_bufferZone l_basicColor) nil)
        (setf (JR.lexicalField this 'f_updateMaxHeight) 14)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this ScoreHudWidget) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_updateMaxWidth) (JR.i32 (* (jm_getSize_0 l_font) 5)))
        (JR.superCall (quote NumberStringHud) (function jm_updateMeasurement_1) this l_graphics)))))
(JR.inheritStatics "ScoreHudWidget" "NumberStringHud")


(JR.classPackage "ScoreHudWidget" "org.allbinary.game.ag.layer.hud.basic.score")

