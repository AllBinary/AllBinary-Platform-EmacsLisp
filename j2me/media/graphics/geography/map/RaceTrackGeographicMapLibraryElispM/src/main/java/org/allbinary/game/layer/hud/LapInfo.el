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
;;;; package org.allbinary.game.layer.hud

(defclass LapInfo (JObject)
  ((f_numberOfLaps :initform 0)
   (f_totalLaps :initform 0)))

(defvar LapInfo.jcell_NULL_LAP_INFO :jnone)
(defun LapInfo.jstatic_NULL_LAP_INFO ()
  (when (eq LapInfo.jcell_NULL_LAP_INFO :jnone) (setq LapInfo.jcell_NULL_LAP_INFO nil) (setq LapInfo.jcell_NULL_LAP_INFO (LapInfo.jnew_1 (JR.i32 (- 1)))))
  LapInfo.jcell_NULL_LAP_INFO)
(defun LapInfo.jset_NULL_LAP_INFO (value) (setq LapInfo.jcell_NULL_LAP_INFO value))
(gv-define-simple-setter LapInfo.jstatic_NULL_LAP_INFO LapInfo.jset_NULL_LAP_INFO)

    
(defun LapInfo.jnew_1 (l_totalLaps)
  (let ((this (make-instance 'LapInfo)))
    (LapInfo.jinit_1 this l_totalLaps)
    this))

(defun LapInfo.jinit_1 (this l_totalLaps)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_totalLaps) l_totalLaps)
        (setf (JR.lexicalField this 'f_numberOfLaps) 1)))
  this)

    
(unless (fboundp 'jm_add_0) (cl-defgeneric jm_add_0 (this)))
(cl-defmethod jm_add_0 ((this LapInfo))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_numberOfLaps) (JR.i32 (+ (JR.lexicalField this 'f_numberOfLaps) 1))))))

    
(unless (fboundp 'jm_getCurrentLap_0) (cl-defgeneric jm_getCurrentLap_0 (this)))
(cl-defmethod jm_getCurrentLap_0 ((this LapInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_numberOfLaps)))))

    
(unless (fboundp 'jm_getTotalLaps_0) (cl-defgeneric jm_getTotalLaps_0 (this)))
(cl-defmethod jm_getTotalLaps_0 ((this LapInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalLaps)))))

    
(unless (fboundp 'jm_isDone_0) (cl-defgeneric jm_isDone_0 (this)))
(cl-defmethod jm_isDone_0 ((this LapInfo))
  (let ()
    (cl-block jreturn
        (if (>= (JR.lexicalField this 'f_numberOfLaps) (JR.lexicalField this 'f_totalLaps))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this LapInfo))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "isDone: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isDone_0 this))
        (jm_append_1 l_stringBuffer " CurrentLap: ")
        (jm_appendint_1 l_stringBuffer (jm_getCurrentLap_0 this))
        (jm_append_1 l_stringBuffer " Total Laps: ")
        (jm_appendint_1 l_stringBuffer (jm_getTotalLaps_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "LapInfo" "org.allbinary.game.layer.hud")

