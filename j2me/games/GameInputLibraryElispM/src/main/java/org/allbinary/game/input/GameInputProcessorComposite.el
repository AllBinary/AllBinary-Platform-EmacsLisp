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

(defclass GameInputProcessorComposite (PlayerGameInput)
  ((f_name :initform nil)
   (f_gameInputProcessorInterface :initform nil)
   (f_NAME_LABEL :initform nil)))

    
(defun GameInputProcessorComposite.jnew_2 (l_name l_gameInputProcessorInterface)
  (let ((this (make-instance 'GameInputProcessorComposite)))
    (GameInputProcessorComposite.jinit_2 this l_name l_gameInputProcessorInterface)
    this))

(defun GameInputProcessorComposite.jinit_2 (this l_name l_gameInputProcessorInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "PlayerGameInput" 3 this (BasicArrayListD.jnew_0) (BasicArrayListD.jnew_0) (JR.i32 (- 1)))
    
    
    (setf (slot-value this 'f_NAME_LABEL) " GameInputProcessorInterface: ") nil)
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_gameInputProcessorInterface) l_gameInputProcessorInterface)))
  this)

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this GameInputProcessorComposite))
  (let (l_list)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_list (jm_getGameKeyEventList_0 this))
            (jm_onInput_1 (JR.lexicalField this 'f_gameInputProcessorInterface) l_list)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GameInputProcessorComposite))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.superCall (quote PlayerGameInput) (function jm_toString_0) this)) (JR.lexicalField this 'f_NAME_LABEL)) (JR.lexicalField this 'f_name)))))))
(JR.inheritStatics "GameInputProcessorComposite" "PlayerGameInput")


(JR.classPackage "GameInputProcessorComposite" "org.allbinary.game.input")

