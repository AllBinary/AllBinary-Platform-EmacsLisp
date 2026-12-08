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
;;;; package org.allbinary.game

(defclass GameInfo (JObject)
  ((f_logUtil :initform nil)
   (f_gameInfoData :initform nil)
   (f_gameType :initform nil)
   (f_gameMode :initform nil)
   (f_playerType :initform nil)
   (f_highestLevel :initform 0)
   (f_currentLevel :initform 0)
   (f_NEW_LEVEL :initform nil)
   (f_SET_CURRENT_LEVEL :initform nil)
   (f_NEXT_GAME_LEVEL :initform nil)))

(defvar GameInfo.jcell_NONE :jnone)
(defun GameInfo.jstatic_NONE ()
  (when (eq GameInfo.jcell_NONE :jnone) (setq GameInfo.jcell_NONE nil) (setq GameInfo.jcell_NONE (GameInfo.jnew_5 (slot-value (GameTypeFactory.jm_getInstance_0) 'f_NONE) (GameMode.jstatic_NONE) (slot-value (PlayerTypesFactory.jm_getInstance_0) 'f_PLAYER_TYPE_ONE) (JR.i32 (- 1)) (JR.i32 (- 1)))))
  GameInfo.jcell_NONE)
(defun GameInfo.jset_NONE (value) (setq GameInfo.jcell_NONE value))
(gv-define-simple-setter GameInfo.jstatic_NONE GameInfo.jset_NONE)

(defvar GameInfo.jcell_LEVEL_NAME :jnone)
(defun GameInfo.jstatic_LEVEL_NAME ()
  (when (eq GameInfo.jcell_LEVEL_NAME :jnone) (setq GameInfo.jcell_LEVEL_NAME nil) (setq GameInfo.jcell_LEVEL_NAME "LEVEL"))
  GameInfo.jcell_LEVEL_NAME)
(defun GameInfo.jset_LEVEL_NAME (value) (setq GameInfo.jcell_LEVEL_NAME value))
(gv-define-simple-setter GameInfo.jstatic_LEVEL_NAME GameInfo.jset_LEVEL_NAME)

    
(defun GameInfo.jnew_5 (l_gameType l_gameMode l_playerType l_highestLevel l_currentLevel)
  (let ((this (make-instance 'GameInfo)))
    (GameInfo.jinit_5 this l_gameType l_gameMode l_playerType l_highestLevel l_currentLevel)
    this))

(defun GameInfo.jinit_5 (this l_gameType l_gameMode l_playerType l_highestLevel l_currentLevel)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameInfoData) (GameInfoData.jm_getInstance_0))
    
    
    
    
    
    (setf (slot-value this 'f_NEW_LEVEL) "New Level: ")
    (setf (slot-value this 'f_SET_CURRENT_LEVEL) "setCurrentLevel")
    (setf (slot-value this 'f_NEXT_GAME_LEVEL) "nextGameLevel")
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameType) l_gameType)
        (setf (JR.lexicalField this 'f_gameMode) l_gameMode)
        (jm_setHighestLevel_1 this l_highestLevel)
        (setf (JR.lexicalField this 'f_currentLevel) l_currentLevel)
        (setf (JR.lexicalField this 'f_playerType) l_playerType)))
  this)

    
(unless (fboundp 'jm_getGameType_0) (cl-defgeneric jm_getGameType_0 (this)))
(cl-defmethod jm_getGameType_0 ((this GameInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameType)))))

    
(unless (fboundp 'jm_getGameMode_0) (cl-defgeneric jm_getGameMode_0 (this)))
(cl-defmethod jm_getGameMode_0 ((this GameInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameMode)))))

    
(unless (fboundp 'jm_getPlayerType_0) (cl-defgeneric jm_getPlayerType_0 (this)))
(cl-defmethod jm_getPlayerType_0 ((this GameInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_playerType)))))

    
(unless (fboundp 'jm_getHighestLevel_0) (cl-defgeneric jm_getHighestLevel_0 (this)))
(cl-defmethod jm_getHighestLevel_0 ((this GameInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_highestLevel)))))

    
(unless (fboundp 'jm_setHighestLevel_1) (cl-defgeneric jm_setHighestLevel_1 (this p1)))
(cl-defmethod jm_setHighestLevel_1 ((this GameInfo) l_highestLevel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_highestLevel) l_highestLevel))))

    
(unless (fboundp 'jm_getCurrentLevel_0) (cl-defgeneric jm_getCurrentLevel_0 (this)))
(cl-defmethod jm_getCurrentLevel_0 ((this GameInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_currentLevel)))))

    
(unless (fboundp 'jm_setCurrentLevel_1) (cl-defgeneric jm_setCurrentLevel_1 (this p1)))
(cl-defmethod jm_setCurrentLevel_1 ((this GameInfo) l_currentLevel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentLevel) l_currentLevel)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (JR.lexicalField this 'f_NEW_LEVEL)) (jm_getCurrentLevel_0 this))) this (JR.lexicalField this 'f_SET_CURRENT_LEVEL)))))

    
(unless (fboundp 'jm_nextGameLevel_0) (cl-defgeneric jm_nextGameLevel_0 (this)))
(cl-defmethod jm_nextGameLevel_0 ((this GameInfo))
  (let ()
    (cl-block jreturn
        (if (< (jm_getCurrentLevel_0 this) (jm_getHighestLevel_0 this))
            (progn
            (setf (JR.lexicalField this 'f_currentLevel) (JR.i32 (+ (JR.lexicalField this 'f_currentLevel) 1)))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_NEXT)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (JR.lexicalField this 'f_NEW_LEVEL)) (jm_getCurrentLevel_0 this))) this (JR.lexicalField this 'f_NEXT_GAME_LEVEL)))))

    
(unless (fboundp 'jm_previousGameLevel_0) (cl-defgeneric jm_previousGameLevel_0 (this)))
(cl-defmethod jm_previousGameLevel_0 ((this GameInfo))
  (let ()
    (cl-block jreturn
        (if (> (jm_getCurrentLevel_0 this) 1)
            (progn
            (setf (JR.lexicalField this 'f_currentLevel) (JR.i32 (- (JR.lexicalField this 'f_currentLevel) 1))))))))

    
(unless (fboundp 'jm_isLastLevel_0) (cl-defgeneric jm_isLastLevel_0 (this)))
(cl-defmethod jm_isLastLevel_0 ((this GameInfo))
  (let ()
    (cl-block jreturn
        (if (>= (jm_getCurrentLevel_0 this) (jm_getHighestLevel_0 this))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_toHashtable_0) (cl-defgeneric jm_toHashtable_0 (this)))
(cl-defmethod jm_toHashtable_0 ((this GameInfo))
  (let (l_hashtable)
    (cl-block jreturn
        (setf l_hashtable (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_hashtable (slot-value (JR.lexicalField this 'f_gameInfoData) 'f_GAME_TYPE) (jm_toString_0 (jm_getGameType_0 this)))
        (jm_put_2 l_hashtable (slot-value (JR.lexicalField this 'f_gameInfoData) 'f_GAME_MODE) (jm_toString_0 (JR.lexicalField this 'f_gameMode)))
        (jm_put_2 l_hashtable (slot-value (JR.lexicalField this 'f_gameInfoData) 'f_PLAYER_TYPE) (jm_toString_0 (JR.lexicalField this 'f_playerType)))
        (jm_put_2 l_hashtable (slot-value (JR.lexicalField this 'f_gameInfoData) 'f_HIGHEST_LEVEL) (JR.str (jm_getHighestLevel_0 this)))
        (jm_put_2 l_hashtable (slot-value (JR.lexicalField this 'f_gameInfoData) 'f_CURRENT_LEVEL) (JR.str (JR.lexicalField this 'f_currentLevel)))
        (cl-return-from jreturn l_hashtable))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GameInfo))
  (let (l_stringBuffer l_commonSeps)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_gameInfoData) 'f_GAME_TYPE))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_EQUALS))
        (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getGameType_0 this)))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_gameInfoData) 'f_GAME_MODE))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_EQUALS))
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_gameMode)))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_gameInfoData) 'f_PLAYER_TYPE))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_EQUALS))
        (jm_append_1 l_stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (JR.lexicalField this 'f_playerType)))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_gameInfoData) 'f_HIGHEST_LEVEL))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (jm_getHighestLevel_0 this))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_COMMA_SEP))
        (jm_append_1 l_stringBuffer (slot-value (JR.lexicalField this 'f_gameInfoData) 'f_CURRENT_LEVEL))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_EQUALS))
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_currentLevel))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "GameInfo" "org.allbinary.game")

