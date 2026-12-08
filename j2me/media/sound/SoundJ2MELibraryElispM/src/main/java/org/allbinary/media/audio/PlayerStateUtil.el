;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media.audio

(defclass PlayerStateUtil (JObject)
  ((f_commonStrings :initform nil)
   (f_UNREALIZED :initform nil)
   (f_REALIZED :initform nil)
   (f_PREFETCHED :initform nil)
   (f_STARTED :initform nil)
   (f_CLOSED :initform nil)))

(defvar PlayerStateUtil.jcell_instance :jnone)
(defun PlayerStateUtil.jstatic_instance ()
  (when (eq PlayerStateUtil.jcell_instance :jnone) (setq PlayerStateUtil.jcell_instance nil) (setq PlayerStateUtil.jcell_instance (PlayerStateUtil.jnew_0)))
  PlayerStateUtil.jcell_instance)
(defun PlayerStateUtil.jset_instance (value) (setq PlayerStateUtil.jcell_instance value))
(gv-define-simple-setter PlayerStateUtil.jstatic_instance PlayerStateUtil.jset_instance)

(defun PlayerStateUtil.jnew_0 ()
  (let ((this (make-instance 'PlayerStateUtil)))
    (PlayerStateUtil.jinit_0 this)
    this))

(defun PlayerStateUtil.jinit_0 (this)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_UNREALIZED) "UNREALIZED")
    (setf (slot-value this 'f_REALIZED) "REALIZED")
    (setf (slot-value this 'f_PREFETCHED) "PREFETCHED")
    (setf (slot-value this 'f_STARTED) "STARTED")
    (setf (slot-value this 'f_CLOSED) "CLOSED")
  this)

    
(defun PlayerStateUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PlayerStateUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_convert_1) (cl-defgeneric jm_convert_1 (this p1)))
(cl-defmethod jm_convert_1 ((this PlayerStateUtil) l_state)
  (let ()
    (cl-block jreturn
        (if (= l_state (Player.jstatic_UNREALIZED))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_UNREALIZED)))
            (if (= l_state (Player.jstatic_REALIZED))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_REALIZED)))
            (if (= l_state (Player.jstatic_PREFETCHED))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_PREFETCHED)))
            (if (= l_state (Player.jstatic_STARTED))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_STARTED)))
            (if (= l_state (Player.jstatic_CLOSED))
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_CLOSED))))))))
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UNKNOWN)))))


(JR.classPackage "PlayerStateUtil" "org.allbinary.media.audio")

