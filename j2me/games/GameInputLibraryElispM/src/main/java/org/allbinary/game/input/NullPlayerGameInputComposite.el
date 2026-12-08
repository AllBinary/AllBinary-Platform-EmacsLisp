;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass NullPlayerGameInputComposite (JObject)
  ())

(JR.registerInterfaces (quote NullPlayerGameInputComposite) (quote (PlayerGameInputCompositeInterface )))

(defvar NullPlayerGameInputComposite.jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE :jnone)
(defun NullPlayerGameInputComposite.jstatic_NULL_PLAYER_GAME_INPUT_COMPOSITE ()
  (when (eq NullPlayerGameInputComposite.jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE :jnone) (setq NullPlayerGameInputComposite.jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE nil) (setq NullPlayerGameInputComposite.jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE (NullPlayerGameInputComposite.jnew_0)))
  NullPlayerGameInputComposite.jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE)
(defun NullPlayerGameInputComposite.jset_NULL_PLAYER_GAME_INPUT_COMPOSITE (value) (setq NullPlayerGameInputComposite.jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE value))
(gv-define-simple-setter NullPlayerGameInputComposite.jstatic_NULL_PLAYER_GAME_INPUT_COMPOSITE NullPlayerGameInputComposite.jset_NULL_PLAYER_GAME_INPUT_COMPOSITE)

(defun NullPlayerGameInputComposite.jnew_0 ()
  (let ((this (make-instance 'NullPlayerGameInputComposite)))
    (NullPlayerGameInputComposite.jinit_0 this)
    this))

(defun NullPlayerGameInputComposite.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this NullPlayerGameInputComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this NullPlayerGameInputComposite) l_layerManager)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_initInputProcessors_0) (cl-defgeneric jm_initInputProcessors_0 (this)))
(cl-defmethod jm_initInputProcessors_0 ((this NullPlayerGameInputComposite))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getPlayerGameInput_0) (cl-defgeneric jm_getPlayerGameInput_0 (this)))
(cl-defmethod jm_getPlayerGameInput_0 ((this NullPlayerGameInputComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoPlayerGameInput.jm_getInstance_0)))))
(JR.inheritStatics "NullPlayerGameInputComposite" "PlayerGameInputCompositeInterface")


(JR.classPackage "NullPlayerGameInputComposite" "org.allbinary.game.input")

