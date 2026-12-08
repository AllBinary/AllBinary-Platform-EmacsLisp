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
;;;; package org.allbinary.input.automation.module.game.skill

(defclass GameSkill (JObject)
  ((f_gameSkillType :initform nil)
   (f_extra :initform nil)
   (f_time :initform 0)
   (f_vector :initform nil)
   (f_GAME_SKILL_LABEL :initform nil)
   (f_EXTRA_LABEL :initform nil)
   (f_TIME_LABEL :initform nil)))

(defvar GameSkill.jcell_hashMap :jnone)
(defun GameSkill.jstatic_hashMap ()
  (when (eq GameSkill.jcell_hashMap :jnone) (setq GameSkill.jcell_hashMap nil) (setq GameSkill.jcell_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0))))
  GameSkill.jcell_hashMap)
(defun GameSkill.jset_hashMap (value) (setq GameSkill.jcell_hashMap value))
(gv-define-simple-setter GameSkill.jstatic_hashMap GameSkill.jset_hashMap)

    
(defun GameSkill.jnew_3 (l_gameSkillType l_extra l_time)
  (let ((this (make-instance 'GameSkill)))
    (GameSkill.jinit_3 this l_gameSkillType l_extra l_time)
    this))

(defun GameSkill.jinit_3 (this l_gameSkillType l_extra l_time)
    
    
    
    
    (setf (slot-value this 'f_GAME_SKILL_LABEL) "GameSkill: ")
    (setf (slot-value this 'f_EXTRA_LABEL) "Extra: ")
    (setf (slot-value this 'f_TIME_LABEL) "Time: ")
  (let ()
    (cl-block jreturn
        (jm_setGameSkillType_1 this l_gameSkillType)
        (jm_setExtra_1 this l_extra)
        (jm_setTime_1 this l_time)
        (setf (JR.lexicalField this 'f_vector) (BasicArrayListD.jnew_0))
        (jm_put_2 (GameSkill.jstatic_hashMap) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 (jm_getGameSkillType_0 this))) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) l_extra)) this)))
  this)

    
(unless (fboundp 'jm_getGameSkillType_0) (cl-defgeneric jm_getGameSkillType_0 (this)))
(cl-defmethod jm_getGameSkillType_0 ((this GameSkill))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameSkillType)))))

    
(unless (fboundp 'jm_setGameSkillType_1) (cl-defgeneric jm_setGameSkillType_1 (this p1)))
(cl-defmethod jm_setGameSkillType_1 ((this GameSkill) l_gameSkillType)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameSkillType) l_gameSkillType))))

    
(unless (fboundp 'jm_getExtra_0) (cl-defgeneric jm_getExtra_0 (this)))
(cl-defmethod jm_getExtra_0 ((this GameSkill))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_extra)))))

    
(unless (fboundp 'jm_setExtra_1) (cl-defgeneric jm_setExtra_1 (this p1)))
(cl-defmethod jm_setExtra_1 ((this GameSkill) l_extra)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_extra) l_extra))))

    
(unless (fboundp 'jm_getTime_0) (cl-defgeneric jm_getTime_0 (this)))
(cl-defmethod jm_getTime_0 ((this GameSkill))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_time)))))

    
(unless (fboundp 'jm_setTime_1) (cl-defgeneric jm_setTime_1 (this p1)))
(cl-defmethod jm_setTime_1 ((this GameSkill) l_time)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_time) l_time))))

    
(unless (fboundp 'jm_addProperty_1) (cl-defgeneric jm_addProperty_1 (this p1)))
(cl-defmethod jm_addProperty_1 ((this GameSkill) l_gameSkillPropertyInterface)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_vector) l_gameSkillPropertyInterface))))

    
(unless (fboundp 'jm_getProperties_0) (cl-defgeneric jm_getProperties_0 (this)))
(cl-defmethod jm_getProperties_0 ((this GameSkill))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_vector)))))

    
(defun GameSkill.jm_getInstance_2 (l_gameSkillType l_extra)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (GameSkill.jstatic_hashMap) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (jm_getName_0 l_gameSkillType)) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) l_extra)))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GameSkill))
  (let (l_commonSeps l_stringBuffer)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_GAME_SKILL_LABEL))
        (jm_append_1 l_stringBuffer (jm_toString_0 (jm_getGameSkillType_0 this)))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_EXTRA_LABEL))
        (jm_append_1 l_stringBuffer (jm_getExtra_0 this))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_SPACE))
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_TIME_LABEL))
        (jm_appendlong_1 l_stringBuffer (JR.i64 (jm_getTime_0 this)))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "GameSkill" "org.allbinary.input.automation.module.game.skill")

