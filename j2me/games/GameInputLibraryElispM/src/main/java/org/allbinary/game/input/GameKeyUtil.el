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

(defclass GameKeyUtil (JObject)
  ())

(defvar GameKeyUtil.jcell_instance :jnone)
(defun GameKeyUtil.jstatic_instance ()
  (when (eq GameKeyUtil.jcell_instance :jnone) (setq GameKeyUtil.jcell_instance nil) (setq GameKeyUtil.jcell_instance (GameKeyUtil.jnew_0)))
  GameKeyUtil.jcell_instance)
(defun GameKeyUtil.jset_instance (value) (setq GameKeyUtil.jcell_instance value))
(gv-define-simple-setter GameKeyUtil.jstatic_instance GameKeyUtil.jset_instance)

(defun GameKeyUtil.jnew_0 ()
  (let ((this (make-instance 'GameKeyUtil)))
    (GameKeyUtil.jinit_0 this)
    this))

(defun GameKeyUtil.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_isDirectionKey_1) (cl-defgeneric jm_isDirectionKey_1 (this p1)))
(cl-defmethod jm_isDirectionKey_1 ((this GameKeyUtil) l_key)
  (let ()
    (cl-block jreturn
        (if (or (or (or (= l_key (Canvas.jstatic_UP)) (= l_key (Canvas.jstatic_DOWN))) (= l_key (Canvas.jstatic_LEFT))) (= l_key (Canvas.jstatic_RIGHT)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(defun GameKeyUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GameKeyUtil.jstatic_instance)))))


(JR.classPackage "GameKeyUtil" "org.allbinary.game.input")

