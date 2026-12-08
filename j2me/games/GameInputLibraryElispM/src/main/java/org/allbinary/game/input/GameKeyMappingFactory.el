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
;;;; package org.allbinary.game.input

(defclass GameKeyMappingFactory (JObject)
  ((f_intKeyToGameKey :initform nil)))

(defvar GameKeyMappingFactory.jcell_instance :jnone)
(defun GameKeyMappingFactory.jstatic_instance ()
  (when (eq GameKeyMappingFactory.jcell_instance :jnone) (setq GameKeyMappingFactory.jcell_instance nil) (setq GameKeyMappingFactory.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  GameKeyMappingFactory.jcell_instance)
(defun GameKeyMappingFactory.jset_instance (value) (setq GameKeyMappingFactory.jcell_instance value))
(gv-define-simple-setter GameKeyMappingFactory.jstatic_instance GameKeyMappingFactory.jset_instance)

    
(defun GameKeyMappingFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (GameKeyMappingFactory.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (GameKeyMappingFactory.jstatic_instance) (GameKeyMappingFactory.jnew_0))))
        (cl-return-from jreturn (GameKeyMappingFactory.jstatic_instance)))))

    
(defun GameKeyMappingFactory.jnew_0 ()
  (let ((this (make-instance 'GameKeyMappingFactory)))
    (GameKeyMappingFactory.jinit_0 this)
    this))

(defun GameKeyMappingFactory.jinit_0 (this)
    (setf (slot-value this 'f_intKeyToGameKey) (JR.newArray nil (slot-value (InputFactory.jm_getInstance_0) 'f_MAX)))
  (let (l_gameKeyFactory)
    (cl-block jreturn
        (setf l_gameKeyFactory (GameKeyFactory.jm_getInstance_0))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_NONE))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_UP))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_DOWN))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_LEFT))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_RIGHT))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_KEY_POUND))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_KEY_STAR))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_KEY_NUM0))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_KEY_NUM1))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_KEY_NUM2))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_KEY_NUM3))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_KEY_NUM4))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_KEY_NUM5))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_KEY_NUM6))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_KEY_NUM7))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_KEY_NUM8))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_KEY_NUM9))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_GAME_A))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_GAME_B))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_GAME_C))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_GAME_D))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_FIRE))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_LEVEL_DOWN))
        (jm_setGameKey_1 this (slot-value l_gameKeyFactory 'f_LEVEL_UP))))
  this)

    
(unless (fboundp 'jm_getGameKey_1) (cl-defgeneric jm_getGameKey_1 (this p1)))
(cl-defmethod jm_getGameKey_1 ((this GameKeyMappingFactory) l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_intKeyToGameKey) l_key)))))

    
(unless (fboundp 'jm_setGameKey_1) (cl-defgeneric jm_setGameKey_1 (this p1)))
(cl-defmethod jm_setGameKey_1 ((this GameKeyMappingFactory) l_gameKey)
  (let ()
    (cl-block jreturn
        (setf (aref (JR.lexicalField this 'f_intKeyToGameKey) (jm_getId_0 l_gameKey)) l_gameKey))))


(JR.classPackage "GameKeyMappingFactory" "org.allbinary.game.input")

