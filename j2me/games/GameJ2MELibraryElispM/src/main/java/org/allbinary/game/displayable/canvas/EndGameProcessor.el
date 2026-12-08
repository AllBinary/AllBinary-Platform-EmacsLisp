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
;;;; package org.allbinary.game.displayable.canvas

(defclass EndGameProcessor (Processor)
  ((f_gameStateFactory :initform nil)
   (f_gameCanvas :initform nil)
   (f_WAIT :initform 0)))

    
(defun EndGameProcessor.jnew_1 (l_gameCanvas)
  (let ((this (make-instance 'EndGameProcessor)))
    (EndGameProcessor.jinit_1 this l_gameCanvas)
    this))

(defun EndGameProcessor.jinit_1 (this l_gameCanvas)
  (JR.superInit "Processor" 0 this)
    (setf (slot-value this 'f_gameStateFactory) (GameStateFactory.jm_getInstance_0))
    
    (setf (slot-value this 'f_WAIT) 5000)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameCanvas) l_gameCanvas)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this EndGameProcessor))
  (let (l_highScoresBase l_highScores)
    (cl-block jreturn
        (if (jm_isHighScoreSubmitted_0 (JR.lexicalField this 'f_gameCanvas))
            (progn
            (if (jm_isElapsedTNT_1 (jm_getGameStateTimeHelper_0 (JR.lexicalField this 'f_gameCanvas)) (JR.lexicalField this 'f_WAIT))
                (progn
                (if (eq (jm_getGameState_0 (JR.lexicalField this 'f_gameCanvas)) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_SHOW_END_RESULT_GAME_STATE))
                    (progn
                    (setf l_highScoresBase (slot-value (JR.lexicalField this 'f_gameCanvas) 'f_highScoresHelper))
                    (setf l_highScores (jm_getSelectedHighScores_0 l_highScoresBase))
                    (if (not (eq l_highScores (NullHighScoresSingletonFactory.jm_getInstance_0)))
                        (progn
                        (jm_selectHighScores_0 l_highScoresBase)
                        (jm_setHighScores_1 (jm_getRealHighScoresPaintable_0 (JR.lexicalField this 'f_gameCanvas)) l_highScores)
                        (jm_setGameState_1 (JR.lexicalField this 'f_gameCanvas) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_SHOW_HIGH_SCORE_GAME_STATE))
                        (jm_setHighScoresPaintable_1 (JR.lexicalField this 'f_gameCanvas) (jm_getRealHighScoresPaintable_0 (JR.lexicalField this 'f_gameCanvas))))))
                    (if (eq (jm_getGameState_0 (JR.lexicalField this 'f_gameCanvas)) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_SHOW_HIGH_SCORE_GAME_STATE))
                    (progn
                    (jm_setGameState_1 (JR.lexicalField this 'f_gameCanvas) (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_SHOW_END_RESULT_GAME_STATE))
                    (jm_setHighScoresPaintable_1 (JR.lexicalField this 'f_gameCanvas) (NullPaintable.jm_getInstance_0))))))))))))
(JR.inheritStatics "EndGameProcessor" "Processor")


(JR.classPackage "EndGameProcessor" "org.allbinary.game.displayable.canvas")

