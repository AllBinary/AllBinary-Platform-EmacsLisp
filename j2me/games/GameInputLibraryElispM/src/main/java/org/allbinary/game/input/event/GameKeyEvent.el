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
;;;; package org.allbinary.game.input.event

(defclass GameKeyEvent (AllBinaryEventObject)
  ((f_sourceId :initform 0)
   (f_repeated :initform nil)
   (f_key :initform 0)
   (f_gameActionKey :initform 0)
   (f_originalKey :initform 0)))

(defvar GameKeyEvent.jcell_NONE :jnone)
(defun GameKeyEvent.jstatic_NONE ()
  (when (eq GameKeyEvent.jcell_NONE :jnone) (setq GameKeyEvent.jcell_NONE nil) (setq GameKeyEvent.jcell_NONE (GameKeyEvent.jnew_6 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) (JR.i32 (- 1)) nil)))
  GameKeyEvent.jcell_NONE)
(defun GameKeyEvent.jset_NONE (value) (setq GameKeyEvent.jcell_NONE value))
(gv-define-simple-setter GameKeyEvent.jstatic_NONE GameKeyEvent.jset_NONE)

    
(defun GameKeyEvent.jm_createEvent_3 (l_anyType l_sourceId l_key)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameKeyEvent.jnew_6 l_anyType l_sourceId 0 0 l_key nil)))))

    
(defun GameKeyEvent.jnew_6 (l_anyType l_sourceId l_originalKey l_gameActionKey l_key l_repeated)
  (let ((this (make-instance 'GameKeyEvent)))
    (GameKeyEvent.jinit_6 this l_anyType l_sourceId l_originalKey l_gameActionKey l_key l_repeated)
    this))

(defun GameKeyEvent.jinit_6 (this l_anyType l_sourceId l_originalKey l_gameActionKey l_key l_repeated)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType)
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_sourceId) l_sourceId)
        (jm_setOriginalKey_1 this l_originalKey)
        (setf (JR.lexicalField this 'f_key) l_key)
        (jm_setGameActionKey_1 this l_gameActionKey)
        (jm_setRepeatEvents_1 this l_repeated)))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this GameKeyEvent) l_anyType)
  (let ()
    (cl-block jreturn
        (jm_setSource_1 this l_anyType))))

    
(unless (fboundp 'jm_setRepeatEvents_1) (cl-defgeneric jm_setRepeatEvents_1 (this p1)))
(cl-defmethod jm_setRepeatEvents_1 ((this GameKeyEvent) l_repeated)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_repeated) l_repeated))))

    
(unless (fboundp 'jm_hasRepeatEvents_0) (cl-defgeneric jm_hasRepeatEvents_0 (this)))
(cl-defmethod jm_hasRepeatEvents_0 ((this GameKeyEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_repeated)))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this GameKeyEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_key)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GameKeyEvent))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.unescape "\\nKey: "))
        (jm_appendint_1 l_stringBuffer (jm_getKey_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getOriginalKey_0) (cl-defgeneric jm_getOriginalKey_0 (this)))
(cl-defmethod jm_getOriginalKey_0 ((this GameKeyEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_originalKey)))))

    
(unless (fboundp 'jm_setOriginalKey_1) (cl-defgeneric jm_setOriginalKey_1 (this p1)))
(cl-defmethod jm_setOriginalKey_1 ((this GameKeyEvent) l_originalKey)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_originalKey) l_originalKey))))

    
(unless (fboundp 'jm_getGameActionKey_0) (cl-defgeneric jm_getGameActionKey_0 (this)))
(cl-defmethod jm_getGameActionKey_0 ((this GameKeyEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameActionKey)))))

    
(unless (fboundp 'jm_setGameActionKey_1) (cl-defgeneric jm_setGameActionKey_1 (this p1)))
(cl-defmethod jm_setGameActionKey_1 ((this GameKeyEvent) l_gameActionKey)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameActionKey) l_gameActionKey))))

    
(unless (fboundp 'jm_getSourceId_0) (cl-defgeneric jm_getSourceId_0 (this)))
(cl-defmethod jm_getSourceId_0 ((this GameKeyEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_sourceId)))))
(JR.inheritStatics "GameKeyEvent" "AllBinaryEventObject")


(JR.classPackage "GameKeyEvent" "org.allbinary.game.input.event")

