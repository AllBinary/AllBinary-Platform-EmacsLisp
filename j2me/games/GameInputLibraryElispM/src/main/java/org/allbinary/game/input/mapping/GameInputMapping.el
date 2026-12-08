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
;;;; package org.allbinary.game.input.mapping

(defclass GameInputMapping (JObject)
  ((f_name :initform nil)
   (f_gameKey :initform nil)))

    
(defun GameInputMapping.jnew_2 (l_name l_gameKey)
  (let ((this (make-instance 'GameInputMapping)))
    (GameInputMapping.jinit_2 this l_name l_gameKey)
    this))

(defun GameInputMapping.jinit_2 (this l_name l_gameKey)
    (setf (slot-value this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_gameKey) (GameKey.jstatic_NULL_GAME_KEY))
  (let ()
    (cl-block jreturn
        (jm_setName_1 this l_name)
        (jm_setGameKey_1 this l_gameKey)))
  this)

    
(unless (fboundp 'jm_setGameKey_1) (cl-defgeneric jm_setGameKey_1 (this p1)))
(cl-defmethod jm_setGameKey_1 ((this GameInputMapping) l_gameKey)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameKey) l_gameKey))))

    
(unless (fboundp 'jm_getGameKey_0) (cl-defgeneric jm_getGameKey_0 (this)))
(cl-defmethod jm_getGameKey_0 ((this GameInputMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameKey)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this GameInputMapping) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GameInputMapping))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))


(JR.classPackage "GameInputMapping" "org.allbinary.game.input.mapping")

