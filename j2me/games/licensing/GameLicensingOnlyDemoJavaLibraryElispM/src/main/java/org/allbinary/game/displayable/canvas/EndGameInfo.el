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

(defclass EndGameInfo (JObject)
  ((f_NORMAL_GAME_OVER_WIN :initform nil)
   (f_TEASER_DEMO_GAME_END_LAST_LEVEL :initform nil)
   (f_TEASER_DEMO_GAME_END :initform nil)
   (f_gameOverStr :initform nil)
   (f_winStr :initform nil)))

(defun EndGameInfo.jnew_0 ()
  (let ((this (make-instance 'EndGameInfo)))
    (EndGameInfo.jinit_0 this)
    this))

(defun EndGameInfo.jinit_0 (this)
    (setf (slot-value this 'f_NORMAL_GAME_OVER_WIN) "You Won")
    (setf (slot-value this 'f_TEASER_DEMO_GAME_END_LAST_LEVEL) "End of Demo.")
    (setf (slot-value this 'f_TEASER_DEMO_GAME_END) "Demo Game Over.")
    (setf (slot-value this 'f_gameOverStr) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_winStr) (JR.lexicalField this 'f_gameOverStr))
  this)

    
(unless (fboundp 'jm_update_2) (cl-defgeneric jm_update_2 (this p1 p2)))
(cl-defmethod jm_update_2 ((this EndGameInfo) l_gameInfo l_myCanvas)
  (let ()
    (cl-block jreturn
        (if (jm_isLastLevel_0 l_gameInfo)
            (progn
            (jm_setWinStr_1 this (JR.lexicalField this 'f_TEASER_DEMO_GAME_END_LAST_LEVEL))
            (jm_setGameOverStr_1 this (JR.lexicalField this 'f_TEASER_DEMO_GAME_END_LAST_LEVEL)))
            (progn
            (jm_setWinStr_1 this (JR.lexicalField this 'f_NORMAL_GAME_OVER_WIN))
            (jm_setGameOverStr_1 this (JR.lexicalField this 'f_TEASER_DEMO_GAME_END)))))))

    
(unless (fboundp 'jm_getGameOverStr_0) (cl-defgeneric jm_getGameOverStr_0 (this)))
(cl-defmethod jm_getGameOverStr_0 ((this EndGameInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameOverStr)))))

    
(unless (fboundp 'jm_setGameOverStr_1) (cl-defgeneric jm_setGameOverStr_1 (this p1)))
(cl-defmethod jm_setGameOverStr_1 ((this EndGameInfo) l_gameOverStr)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameOverStr) l_gameOverStr))))

    
(unless (fboundp 'jm_getWinStr_0) (cl-defgeneric jm_getWinStr_0 (this)))
(cl-defmethod jm_getWinStr_0 ((this EndGameInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_winStr)))))

    
(unless (fboundp 'jm_setWinStr_1) (cl-defgeneric jm_setWinStr_1 (this p1)))
(cl-defmethod jm_setWinStr_1 ((this EndGameInfo) l_winStr)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_winStr) l_winStr))))


(JR.classPackage "EndGameInfo" "org.allbinary.game.displayable.canvas")

