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
;;;; package org.allbinary.game.displayable.canvas

(defclass NullAllBinaryGameCanvas (JObject)
  ())

(JR.registerInterfaces (quote NullAllBinaryGameCanvas) (quote (AllBinaryGameCanvasInterface )))

(defvar NullAllBinaryGameCanvas.jcell_NULL_ALLBINARY_GAME_CANVAS :jnone)
(defun NullAllBinaryGameCanvas.jstatic_NULL_ALLBINARY_GAME_CANVAS ()
  (when (eq NullAllBinaryGameCanvas.jcell_NULL_ALLBINARY_GAME_CANVAS :jnone) (setq NullAllBinaryGameCanvas.jcell_NULL_ALLBINARY_GAME_CANVAS nil) (setq NullAllBinaryGameCanvas.jcell_NULL_ALLBINARY_GAME_CANVAS (NullAllBinaryGameCanvas.jnew_0)))
  NullAllBinaryGameCanvas.jcell_NULL_ALLBINARY_GAME_CANVAS)
(defun NullAllBinaryGameCanvas.jset_NULL_ALLBINARY_GAME_CANVAS (value) (setq NullAllBinaryGameCanvas.jcell_NULL_ALLBINARY_GAME_CANVAS value))
(gv-define-simple-setter NullAllBinaryGameCanvas.jstatic_NULL_ALLBINARY_GAME_CANVAS NullAllBinaryGameCanvas.jset_NULL_ALLBINARY_GAME_CANVAS)

(defun NullAllBinaryGameCanvas.jnew_0 ()
  (let ((this (make-instance 'NullAllBinaryGameCanvas)))
    (NullAllBinaryGameCanvas.jinit_0 this)
    this))

(defun NullAllBinaryGameCanvas.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getLayerManager_0) (cl-defgeneric jm_getLayerManager_0 (this)))
(cl-defmethod jm_getLayerManager_0 ((this NullAllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_addCommand_1) (cl-defgeneric jm_addCommand_1 (this p1)))
(cl-defmethod jm_addCommand_1 ((this NullAllBinaryGameCanvas) l_cmd)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this NullAllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this NullAllBinaryGameCanvas))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_removeCommand_1) (cl-defgeneric jm_removeCommand_1 (this p1)))
(cl-defmethod jm_removeCommand_1 ((this NullAllBinaryGameCanvas) l_cmd)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setCommandListener_1) (cl-defgeneric jm_setCommandListener_1 (this p1)))
(cl-defmethod jm_setCommandListener_1 ((this NullAllBinaryGameCanvas) l_l)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))
(JR.inheritStatics "NullAllBinaryGameCanvas" "AllBinaryGameCanvasInterface")


(JR.classPackage "NullAllBinaryGameCanvas" "org.allbinary.game.displayable.canvas")

