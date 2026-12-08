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
;;;; package org.allbinary.game.configuration.feature

(defclass GameFeatureItemCommandListener (JObject)
  ((f_logUtil :initform nil)
   (f_gameOptionsForm :initform nil)))

(JR.registerInterfaces (quote GameFeatureItemCommandListener) (quote (ItemCommandListener )))

    
(defun GameFeatureItemCommandListener.jnew_1 (l_gameOptionsForm)
  (let ((this (make-instance 'GameFeatureItemCommandListener)))
    (GameFeatureItemCommandListener.jinit_1 this l_gameOptionsForm)
    this))

(defun GameFeatureItemCommandListener.jinit_1 (this l_gameOptionsForm)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameOptionsForm) l_gameOptionsForm)))
  this)

    
(unless (fboundp 'jm_commandAction_2) (cl-defgeneric jm_commandAction_2 (this p1 p2)))
(cl-defmethod jm_commandAction_2 ((this GameFeatureItemCommandListener) l_command l_item)
  (let (l_itemLabel l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_itemLabel (jm_getLabel_0 l_item))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_ITEM_LABEL)) l_itemLabel)) this (slot-value (MidletStrings.jm_getInstance_0) 'f_COMMAND_ACTION))
            (if (JR.instanceOf l_item 'GameConfigurationGauge)
                (progn
                (jm_change_2 (GameConfigurationUtil.jm_getInstance_0) (JR.lexicalField this 'f_gameOptionsForm) l_item)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value (MidletStrings.jm_getInstance_0) 'f_COMMAND_ACTION) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "GameFeatureItemCommandListener" "ItemCommandListener")


(JR.classPackage "GameFeatureItemCommandListener" "org.allbinary.game.configuration.feature")

