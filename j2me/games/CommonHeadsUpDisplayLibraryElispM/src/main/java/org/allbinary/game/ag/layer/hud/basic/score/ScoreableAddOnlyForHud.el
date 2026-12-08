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

(defclass ScoreableAddOnlyForHud (Scoreable)
  ((f_scoreHudWidget :initform nil)))

    
(defun ScoreableAddOnlyForHud.jnew_1 (l_scoreVectorGraphic)
  (let ((this (make-instance 'ScoreableAddOnlyForHud)))
    (ScoreableAddOnlyForHud.jinit_1 this l_scoreVectorGraphic)
    this))

(defun ScoreableAddOnlyForHud.jinit_1 (this l_scoreVectorGraphic)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Scoreable" 1 this 0)
     nil)
        (setf (JR.lexicalField this 'f_scoreHudWidget) l_scoreVectorGraphic)
        (jm_set_1 (jm_getScoreHudWidget_0 this) 0)))
  this)

    
(unless (fboundp 'jm_removePoints_1) (cl-defgeneric jm_removePoints_1 (this p1)))
(cl-defmethod jm_removePoints_1 ((this ScoreableAddOnlyForHud) l_points)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addPoints_1) (cl-defgeneric jm_addPoints_1 (this p1)))
(cl-defmethod jm_addPoints_1 ((this ScoreableAddOnlyForHud) l_points)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Scoreable) (function jm_addPoints_1) this l_points)
        (jm_add_1 (jm_getScoreHudWidget_0 this) l_points))))

    
(unless (fboundp 'jm_getScoreHudWidget_0) (cl-defgeneric jm_getScoreHudWidget_0 (this)))
(cl-defmethod jm_getScoreHudWidget_0 ((this ScoreableAddOnlyForHud))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_scoreHudWidget)))))
(JR.inheritStatics "ScoreableAddOnlyForHud" "Scoreable")


(JR.classPackage "ScoreableAddOnlyForHud" "org.allbinary.game.ag.layer.hud.basic.score")

